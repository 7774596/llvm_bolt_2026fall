
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/blend/O2-shuffled.off:	file format elf64-x86-64

Disassembly of section .text:

0000000000a00000 <blend_pixel>:
  a00000: f3 0f 1e fa                  	endbr64
  a00004: 39 f7                        	cmpl	%esi, %edi
  a00006: 89 d6                        	movl	%edx, %esi
  a00008: 8d 44 0a 02                  	leal	0x2(%rdx,%rcx), %eax
  a0000c: 0f 43 f1                     	cmovael	%ecx, %esi
  a0000f: 8d 04 70                     	leal	(%rax,%rsi,2), %eax
  a00012: c1 e8 02                     	shrl	$0x2, %eax
  a00015: c3                           	retq
