# REQUIRES: system-linux
# RUN: llvm-mc -filetype=obj -triple=x86_64-unknown-linux %s -o %t.o
# RUN: link_fdata %s %t.o %t.fdata
# RUN: llvm-strip --strip-unneeded %t.o
# RUN: ld.lld --emit-relocs %t.o -o %t.exe
# RUN: llvm-bolt %t.exe --data %t.fdata -o %t.bolt --lite=0 --verify-cfg --cmov-conversion --cmov-conversion-diamond -v=2 | FileCheck %s
# RUN: llvm-objdump -d --disassemble-symbols=CfaReg,CfaOneInstruction %t.bolt | FileCheck %s --check-prefix=CODE

# When the branch is taken, %rdx holds zero. An unconditional MOV from %rdx
# would transiently clear the destination before the CMOV selects %rsi.
# Each original path always leaves the destination equal to its old value.
.macro Diamond Name, Rule, Dst=%rax, FalseSrc=%rdx
.globl \Name
.type \Name, @function
\Name:
  .cfi_startproc
.ifc \Rule,cfa
  leaq 8(%rsp), %rax
  .cfi_def_cfa %rax, 0
.endif
.ifc \Rule,saved
  movq (%rsp), %rax
  .cfi_register %rip, %rax
.endif
.ifc \Rule,same
  .cfi_same_value %rax
.endif
.ifc \Rule,expr
  leaq 8(%rsp), %rax
  # DW_CFA_def_cfa_expression(DW_OP_breg0 0).
  .cfi_escape 0x0f, 0x02, 0x70, 0x00
.endif
  movq \Dst, %rsi
  movq \Dst, %rdx
  xorl %ecx, %ecx
  cmpl $0, %edi
  cmovneq %rcx, %rdx
  testl %edi, %edi
\Name\()_branch: jne \Name\()_taken
\Name\()_fall:   movq \FalseSrc, \Dst
\Name\()_jump:   jmp \Name\()_join
\Name\()_taken:  movq %rsi, \Dst
\Name\()_join:
  retq
  .cfi_endproc
.size \Name, .-\Name
.endm

.globl _start
.type _start, @function
_start:
  movl $1, %edi
  callq CfaReg
  movl $60, %eax
  xorl %edi, %edi
  syscall
.size _start, .-_start

Diamond CfaReg, cfa
# FDATA: 0 [unknown] 0 1 CfaReg 0 0 10000
# FDATA: 1 CfaReg #CfaReg_branch# 1 CfaReg #CfaReg_taken# 2400 5000
# FDATA: 1 CfaReg #CfaReg_branch# 1 CfaReg #CfaReg_fall# 0 5000
# FDATA: 1 CfaReg #CfaReg_jump# 1 CfaReg #CfaReg_join# 0 5000
# CHECK-DAG: CMOVDiamond: CfaReg, converted static 0/1
# CODE-LABEL: <CfaReg>:
# CODE: testl %edi, %edi
# CODE-NEXT: {{.*}}jne

Diamond SavedInReg, saved
# FDATA: 0 [unknown] 0 1 SavedInReg 0 0 10000
# FDATA: 1 SavedInReg #SavedInReg_branch# 1 SavedInReg #SavedInReg_taken# 2400 5000
# FDATA: 1 SavedInReg #SavedInReg_branch# 1 SavedInReg #SavedInReg_fall# 0 5000
# FDATA: 1 SavedInReg #SavedInReg_jump# 1 SavedInReg #SavedInReg_join# 0 5000
# CHECK-DAG: CMOVDiamond: SavedInReg, converted static 0/1

Diamond SameValue, same
# FDATA: 0 [unknown] 0 1 SameValue 0 0 10000
# FDATA: 1 SameValue #SameValue_branch# 1 SameValue #SameValue_taken# 2400 5000
# FDATA: 1 SameValue #SameValue_branch# 1 SameValue #SameValue_fall# 0 5000
# FDATA: 1 SameValue #SameValue_jump# 1 SameValue #SameValue_join# 0 5000
# CHECK-DAG: CMOVDiamond: SameValue, converted static 0/1

Diamond CfaExpr, expr
# FDATA: 0 [unknown] 0 1 CfaExpr 0 0 10000
# FDATA: 1 CfaExpr #CfaExpr_branch# 1 CfaExpr #CfaExpr_taken# 2400 5000
# FDATA: 1 CfaExpr #CfaExpr_branch# 1 CfaExpr #CfaExpr_fall# 0 5000
# FDATA: 1 CfaExpr #CfaExpr_jump# 1 CfaExpr #CfaExpr_join# 0 5000
# CHECK-DAG: CMOVDiamond: CfaExpr, converted static 0/1

Diamond CalleeSaved, none, %rbx
# FDATA: 0 [unknown] 0 1 CalleeSaved 0 0 10000
# FDATA: 1 CalleeSaved #CalleeSaved_branch# 1 CalleeSaved #CalleeSaved_taken# 2400 5000
# FDATA: 1 CalleeSaved #CalleeSaved_branch# 1 CalleeSaved #CalleeSaved_fall# 0 5000
# FDATA: 1 CalleeSaved #CalleeSaved_jump# 1 CalleeSaved #CalleeSaved_join# 0 5000
# CHECK-DAG: CMOVDiamond: CalleeSaved, converted static 0/1

Diamond Ordinary, none
# FDATA: 0 [unknown] 0 1 Ordinary 0 0 10000
# FDATA: 1 Ordinary #Ordinary_branch# 1 Ordinary #Ordinary_taken# 2400 5000
# FDATA: 1 Ordinary #Ordinary_branch# 1 Ordinary #Ordinary_fall# 0 5000
# FDATA: 1 Ordinary #Ordinary_jump# 1 Ordinary #Ordinary_join# 0 5000
# CHECK-DAG: CMOVDiamond: Ordinary, converted static 1/1

Diamond CfaOneInstruction, cfa, %rax, %rax
# FDATA: 0 [unknown] 0 1 CfaOneInstruction 0 0 10000
# FDATA: 1 CfaOneInstruction #CfaOneInstruction_branch# 1 CfaOneInstruction #CfaOneInstruction_taken# 2400 5000
# FDATA: 1 CfaOneInstruction #CfaOneInstruction_branch# 1 CfaOneInstruction #CfaOneInstruction_fall# 0 5000
# FDATA: 1 CfaOneInstruction #CfaOneInstruction_jump# 1 CfaOneInstruction #CfaOneInstruction_join# 0 5000
# CHECK-DAG: CMOVDiamond: CfaOneInstruction, converted static 1/1
# CODE-LABEL: <CfaOneInstruction>:
# CODE: testl %edi, %edi
# CODE-NEXT: {{.*}}cmovneq %rsi, %rax
