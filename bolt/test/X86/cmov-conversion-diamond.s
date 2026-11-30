# REQUIRES: system-linux

# RUN: llvm-mc -filetype=obj -triple x86_64-unknown-linux %s -o %t.o
# RUN: link_fdata %s %t.o %t.fdata
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: ld.lld --emit-relocs %t.o -o %t.exe
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.base --lite=0 --verify-cfg --cmov-conversion
# RUN: llvm-objdump -d --disassemble-symbols=HotDiamond %t.base | FileCheck %s --check-prefix=BRANCH
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.diamond --lite=0 --verify-cfg --cmov-conversion --cmov-conversion-diamond | FileCheck %s --check-prefix=STATS
# RUN: llvm-objdump -d --disassemble-symbols=HotDiamond,AliasDiamond,Hot32,TakenSelf32,DefaultSelf32,SameSource32,BothSelf32,BothSelf64 %t.diamond | FileCheck %s --check-prefix=CMOV
# RUN: llvm-objdump -d --disassemble-symbols=PredictableDiamond,SmallProfileDiamond,MemoryDiamond,DifferentDstDiamond,ExtraPredDiamond,NoProfileDiamond,MixedWidth,StackPointer32,Narrow16 %t.diamond | FileCheck %s --check-prefix=SKIP

# RUN: %if native && x86_64-linux %{ %t.exe && %t.diamond %}

# STATS: CMOVDiamond total: converted static 8/10
# BRANCH: testl %edi, %edi
# BRANCH-NEXT: {{.*}}jne
# CMOV-LABEL: <HotDiamond>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}movq %rdx, %rax
# CMOV-NEXT: {{.*}}cmovneq %rsi, %rax
# CMOV-NEXT: {{.*}}retq

.text
# Seed full 64-bit registers and check the full result for both outcomes.
# The caller also checks the ZF written by the diamond's TEST.
.macro Check32 Name, Cond, Expected
  movabsq $0x1234567800000007, %rax
  movl $\Cond, %edi
  callq \Name
.if \Cond
  je .Lfailure
.else
  jne .Lfailure
.endif
  cmpq $\Expected, %rax
  jne .Lfailure
.endm

.globl _start
.type _start, @function
_start:
  movabsq $0x8765432100000005, %rsi
  movabsq $0xfedcba9800000006, %rdx
  Check32 Hot32, 0, 6
  Check32 Hot32, 1, 5
  Check32 TakenSelf32, 0, 6
  Check32 TakenSelf32, 1, 7
  Check32 DefaultSelf32, 0, 7
  Check32 DefaultSelf32, 1, 5
  Check32 SameSource32, 0, 6
  Check32 SameSource32, 1, 6
  xorl %edi, %edi
  jmp .Lexit
.Lfailure:
  movl $1, %edi
.Lexit:
  movl $60, %eax
  syscall
.size _start, .-_start

.macro Diamond Name, TrueValue, TrueDst=%rax, ExtraPred=0, FalseValue=%rdx, FalseDst=%rax, TrueMov=movq, FalseMov=movq
.globl \Name
.type \Name, @function
\Name:
.if \ExtraPred
  testl %ecx, %ecx
\Name\()_early_branch:
  jne \Name\()_taken
\Name\()_head:
.endif
  testl %edi, %edi
\Name\()_branch:
  jne \Name\()_taken
\Name\()_fallthrough:
  \FalseMov \FalseValue, \FalseDst
\Name\()_jump:
  jmp \Name\()_join
\Name\()_taken:
  \TrueMov \TrueValue, \TrueDst
\Name\()_join:
  retq
.size \Name, .-\Name
.endm

Diamond HotDiamond, %rsi
# FDATA: 0 [unknown] 0 1 HotDiamond 0 0 10000
# FDATA: 1 HotDiamond #HotDiamond_branch# 1 HotDiamond #HotDiamond_taken# 2400 5000
# FDATA: 1 HotDiamond #HotDiamond_branch# 1 HotDiamond #HotDiamond_fallthrough# 0 5000
# FDATA: 1 HotDiamond #HotDiamond_jump# 1 HotDiamond #HotDiamond_join# 0 5000

Diamond PredictableDiamond, %rsi
# FDATA: 0 [unknown] 0 1 PredictableDiamond 0 0 10000
# FDATA: 1 PredictableDiamond #PredictableDiamond_branch# 1 PredictableDiamond #PredictableDiamond_taken# 1 5000
# FDATA: 1 PredictableDiamond #PredictableDiamond_branch# 1 PredictableDiamond #PredictableDiamond_fallthrough# 0 5000
# FDATA: 1 PredictableDiamond #PredictableDiamond_jump# 1 PredictableDiamond #PredictableDiamond_join# 0 5000
# SKIP-LABEL: <PredictableDiamond>:
# SKIP: jne

Diamond SmallProfileDiamond, %rsi
# FDATA: 0 [unknown] 0 1 SmallProfileDiamond 0 0 100
# FDATA: 1 SmallProfileDiamond #SmallProfileDiamond_branch# 1 SmallProfileDiamond #SmallProfileDiamond_taken# 24 50
# FDATA: 1 SmallProfileDiamond #SmallProfileDiamond_branch# 1 SmallProfileDiamond #SmallProfileDiamond_fallthrough# 0 50
# FDATA: 1 SmallProfileDiamond #SmallProfileDiamond_jump# 1 SmallProfileDiamond #SmallProfileDiamond_join# 0 50
# SKIP-LABEL: <SmallProfileDiamond>:
# SKIP: jne

Diamond AliasDiamond, %rax
# FDATA: 0 [unknown] 0 1 AliasDiamond 0 0 10000
# FDATA: 1 AliasDiamond #AliasDiamond_branch# 1 AliasDiamond #AliasDiamond_taken# 2400 5000
# FDATA: 1 AliasDiamond #AliasDiamond_branch# 1 AliasDiamond #AliasDiamond_fallthrough# 0 5000
# FDATA: 1 AliasDiamond #AliasDiamond_jump# 1 AliasDiamond #AliasDiamond_join# 0 5000
# CMOV-LABEL: <AliasDiamond>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}cmoveq %rdx, %rax
# CMOV-NEXT: {{.*}}retq

Diamond MemoryDiamond, (%rsi)
# FDATA: 0 [unknown] 0 1 MemoryDiamond 0 0 10000
# FDATA: 1 MemoryDiamond #MemoryDiamond_branch# 1 MemoryDiamond #MemoryDiamond_taken# 2400 5000
# FDATA: 1 MemoryDiamond #MemoryDiamond_branch# 1 MemoryDiamond #MemoryDiamond_fallthrough# 0 5000
# FDATA: 1 MemoryDiamond #MemoryDiamond_jump# 1 MemoryDiamond #MemoryDiamond_join# 0 5000
# SKIP-LABEL: <MemoryDiamond>:
# SKIP: jne

Diamond DifferentDstDiamond, %rsi, %rcx
# FDATA: 0 [unknown] 0 1 DifferentDstDiamond 0 0 10000
# FDATA: 1 DifferentDstDiamond #DifferentDstDiamond_branch# 1 DifferentDstDiamond #DifferentDstDiamond_taken# 2400 5000
# FDATA: 1 DifferentDstDiamond #DifferentDstDiamond_branch# 1 DifferentDstDiamond #DifferentDstDiamond_fallthrough# 0 5000
# FDATA: 1 DifferentDstDiamond #DifferentDstDiamond_jump# 1 DifferentDstDiamond #DifferentDstDiamond_join# 0 5000
# SKIP-LABEL: <DifferentDstDiamond>:
# SKIP: jne

Diamond ExtraPredDiamond, %rsi, %rax, 1
# FDATA: 0 [unknown] 0 1 ExtraPredDiamond 0 0 10001
# FDATA: 1 ExtraPredDiamond #ExtraPredDiamond_early_branch# 1 ExtraPredDiamond #ExtraPredDiamond_taken# 0 1
# FDATA: 1 ExtraPredDiamond #ExtraPredDiamond_early_branch# 1 ExtraPredDiamond #ExtraPredDiamond_head# 0 10000
# FDATA: 1 ExtraPredDiamond #ExtraPredDiamond_branch# 1 ExtraPredDiamond #ExtraPredDiamond_taken# 2400 5000
# FDATA: 1 ExtraPredDiamond #ExtraPredDiamond_branch# 1 ExtraPredDiamond #ExtraPredDiamond_fallthrough# 0 5000
# FDATA: 1 ExtraPredDiamond #ExtraPredDiamond_jump# 1 ExtraPredDiamond #ExtraPredDiamond_join# 0 5000
# SKIP-LABEL: <ExtraPredDiamond>:
# SKIP: jne
# SKIP: jne

Diamond Hot32, %esi, %eax, FalseValue=%edx, FalseDst=%eax, TrueMov=movl, FalseMov=movl
# FDATA: 0 [unknown] 0 1 Hot32 0 0 10000
# FDATA: 1 Hot32 #Hot32_branch# 1 Hot32 #Hot32_taken# 2400 5000
# FDATA: 1 Hot32 #Hot32_branch# 1 Hot32 #Hot32_fallthrough# 0 5000
# FDATA: 1 Hot32 #Hot32_jump# 1 Hot32 #Hot32_join# 0 5000
# CMOV-LABEL: <Hot32>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}movl %edx, %eax
# CMOV-NEXT: {{.*}}cmovnel %esi, %eax
# CMOV-NEXT: {{.*}}retq

Diamond TakenSelf32, %eax, %eax, FalseValue=%edx, FalseDst=%eax, TrueMov=movl, FalseMov=movl
# FDATA: 0 [unknown] 0 1 TakenSelf32 0 0 10000
# FDATA: 1 TakenSelf32 #TakenSelf32_branch# 1 TakenSelf32 #TakenSelf32_taken# 2400 5000
# FDATA: 1 TakenSelf32 #TakenSelf32_branch# 1 TakenSelf32 #TakenSelf32_fallthrough# 0 5000
# FDATA: 1 TakenSelf32 #TakenSelf32_jump# 1 TakenSelf32 #TakenSelf32_join# 0 5000
# CMOV-LABEL: <TakenSelf32>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}cmovel %edx, %eax
# CMOV-NEXT: {{.*}}retq

Diamond DefaultSelf32, %esi, %eax, FalseValue=%eax, FalseDst=%eax, TrueMov=movl, FalseMov=movl
# FDATA: 0 [unknown] 0 1 DefaultSelf32 0 0 10000
# FDATA: 1 DefaultSelf32 #DefaultSelf32_branch# 1 DefaultSelf32 #DefaultSelf32_taken# 2400 5000
# FDATA: 1 DefaultSelf32 #DefaultSelf32_branch# 1 DefaultSelf32 #DefaultSelf32_fallthrough# 0 5000
# FDATA: 1 DefaultSelf32 #DefaultSelf32_jump# 1 DefaultSelf32 #DefaultSelf32_join# 0 5000
# CMOV-LABEL: <DefaultSelf32>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}cmovnel %esi, %eax
# CMOV-NEXT: {{.*}}retq

Diamond SameSource32, %edx, %eax, FalseValue=%edx, FalseDst=%eax, TrueMov=movl, FalseMov=movl
# FDATA: 0 [unknown] 0 1 SameSource32 0 0 10000
# FDATA: 1 SameSource32 #SameSource32_branch# 1 SameSource32 #SameSource32_taken# 2400 5000
# FDATA: 1 SameSource32 #SameSource32_branch# 1 SameSource32 #SameSource32_fallthrough# 0 5000
# FDATA: 1 SameSource32 #SameSource32_jump# 1 SameSource32 #SameSource32_join# 0 5000
# CMOV-LABEL: <SameSource32>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}movl %edx, %eax
# CMOV-NEXT: {{.*}}retq

Diamond BothSelf32, %eax, %eax, FalseValue=%eax, FalseDst=%eax, TrueMov=movl, FalseMov=movl
# FDATA: 0 [unknown] 0 1 BothSelf32 0 0 10000
# FDATA: 1 BothSelf32 #BothSelf32_branch# 1 BothSelf32 #BothSelf32_taken# 2400 5000
# FDATA: 1 BothSelf32 #BothSelf32_branch# 1 BothSelf32 #BothSelf32_fallthrough# 0 5000
# FDATA: 1 BothSelf32 #BothSelf32_jump# 1 BothSelf32 #BothSelf32_join# 0 5000
# CMOV-LABEL: <BothSelf32>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}movl %eax, %eax
# CMOV-NEXT: {{.*}}retq

Diamond BothSelf64, %rax, %rax, FalseValue=%rax, FalseDst=%rax, TrueMov=movq, FalseMov=movq
# FDATA: 0 [unknown] 0 1 BothSelf64 0 0 10000
# FDATA: 1 BothSelf64 #BothSelf64_branch# 1 BothSelf64 #BothSelf64_taken# 2400 5000
# FDATA: 1 BothSelf64 #BothSelf64_branch# 1 BothSelf64 #BothSelf64_fallthrough# 0 5000
# FDATA: 1 BothSelf64 #BothSelf64_jump# 1 BothSelf64 #BothSelf64_join# 0 5000
# CMOV-LABEL: <BothSelf64>:
# CMOV: testl %edi, %edi
# CMOV-NEXT: {{.*}}retq

Diamond MixedWidth, %esi, %eax, TrueMov=movl
# FDATA: 0 [unknown] 0 1 MixedWidth 0 0 10000
# FDATA: 1 MixedWidth #MixedWidth_branch# 1 MixedWidth #MixedWidth_taken# 2400 5000
# FDATA: 1 MixedWidth #MixedWidth_branch# 1 MixedWidth #MixedWidth_fallthrough# 0 5000
# FDATA: 1 MixedWidth #MixedWidth_jump# 1 MixedWidth #MixedWidth_join# 0 5000
# SKIP-LABEL: <MixedWidth>:
# SKIP: jne

Diamond StackPointer32, %esi, %esp, FalseValue=%edx, FalseDst=%esp, TrueMov=movl, FalseMov=movl
# FDATA: 0 [unknown] 0 1 StackPointer32 0 0 10000
# FDATA: 1 StackPointer32 #StackPointer32_branch# 1 StackPointer32 #StackPointer32_taken# 2400 5000
# FDATA: 1 StackPointer32 #StackPointer32_branch# 1 StackPointer32 #StackPointer32_fallthrough# 0 5000
# FDATA: 1 StackPointer32 #StackPointer32_jump# 1 StackPointer32 #StackPointer32_join# 0 5000
# SKIP-LABEL: <StackPointer32>:
# SKIP: jne

Diamond Narrow16, %si, %ax, FalseValue=%dx, FalseDst=%ax, TrueMov=movw, FalseMov=movw
# FDATA: 0 [unknown] 0 1 Narrow16 0 0 10000
# FDATA: 1 Narrow16 #Narrow16_branch# 1 Narrow16 #Narrow16_taken# 2400 5000
# FDATA: 1 Narrow16 #Narrow16_branch# 1 Narrow16 #Narrow16_fallthrough# 0 5000
# FDATA: 1 Narrow16 #Narrow16_jump# 1 Narrow16 #Narrow16_join# 0 5000
# SKIP-LABEL: <Narrow16>:
# SKIP: jne

Diamond NoProfileDiamond, %rsi
# SKIP-LABEL: <NoProfileDiamond>:
# SKIP: jne
