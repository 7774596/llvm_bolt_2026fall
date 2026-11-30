
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/experiment/scalar-shuffled.diamond:	file format elf64-x86-64

Disassembly of section .text:

0000000000e00440 <select_scalar>:
  e00440: 85 ff                        	testl	%edi, %edi
  e00442: 48 89 d0                     	movq	%rdx, %rax
  e00445: 48 0f 45 c6                  	cmovneq	%rsi, %rax
  e00449: c3                           	retq
