
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/experiment/scalar-shuffled.base:	file format elf64-x86-64

Disassembly of section .text:

0000000000e00440 <select_scalar>:
  e00440: 85 ff                        	testl	%edi, %edi
  e00442: 75 05                        	jne	0xe00449 <select_scalar+0x9>
  e00444: 48 89 d0                     	movq	%rdx, %rax
  e00447: eb 03                        	jmp	0xe0044c <select_scalar+0xc>
  e00449: 48 89 f0                     	movq	%rsi, %rax
  e0044c: c3                           	retq
