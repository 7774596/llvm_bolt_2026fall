
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/blend/Og-shuffled.v2:	file format elf64-x86-64

Disassembly of section .text:

0000000000a00000 <blend_pixel>:
  a00000: f3 0f 1e fa                  	endbr64
  a00004: 39 f7                        	cmpl	%esi, %edi
  a00006: 89 d0                        	movl	%edx, %eax
  a00008: 0f 43 c1                     	cmovael	%ecx, %eax
  a0000b: 01 d1                        	addl	%edx, %ecx
  a0000d: 8d 44 41 02                  	leal	0x2(%rcx,%rax,2), %eax
  a00011: c1 e8 02                     	shrl	$0x2, %eax
  a00014: c3                           	retq
