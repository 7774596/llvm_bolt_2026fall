
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/conditions-v2/async-unwind/v1:	file format elf64-x86-64

Disassembly of section .text:

0000000000600000 <CfaReg>:
  600000:      	leaq	0x8(%rsp), %rax
  600005:      	movq	%rax, %rsi
  600008:      	movq	%rax, %rdx
  60000b:      	xorl	%ecx, %ecx
  60000d:      	cmpl	$0x0, %edi
  600010:      	cmovneq	%rcx, %rdx
  600014:      	testl	%edi, %edi
  600016:      	movq	%rdx, %rax
  600019:      	cmovneq	%rsi, %rax
  60001d:      	retq
