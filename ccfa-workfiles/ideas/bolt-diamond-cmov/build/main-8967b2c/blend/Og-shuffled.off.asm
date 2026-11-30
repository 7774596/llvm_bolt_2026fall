
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/blend/Og-shuffled.off:	file format elf64-x86-64

Disassembly of section .text:

0000000000a00000 <blend_pixel>:
  a00000: f3 0f 1e fa                  	endbr64
  a00004: 39 f7                        	cmpl	%esi, %edi
  a00006: 73 0c                        	jae	0xa00014 <blend_pixel+0x14>
  a00008: 89 d0                        	movl	%edx, %eax
  a0000a: 01 d1                        	addl	%edx, %ecx
  a0000c: 8d 44 41 02                  	leal	0x2(%rcx,%rax,2), %eax
  a00010: c1 e8 02                     	shrl	$0x2, %eax
  a00013: c3                           	retq
  a00014: 89 c8                        	movl	%ecx, %eax
  a00016: eb f2                        	jmp	0xa0000a <blend_pixel+0xa>
