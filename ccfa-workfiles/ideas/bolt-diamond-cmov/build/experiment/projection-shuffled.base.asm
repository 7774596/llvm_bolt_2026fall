
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/experiment/projection-shuffled.base:	file format elf64-x86-64

Disassembly of section .text:

0000000000e00440 <select_projection>:
  e00440: 4d 85 c0                     	testq	%r8, %r8
  e00443: 74 24                        	je	0xe00469 <select_projection+0x29>
  e00445: 31 c0                        	xorl	%eax, %eax
  e00447: 4c 8b 0c c6                  	movq	(%rsi,%rax,8), %r9
  e0044b: 4c 8b 14 c2                  	movq	(%rdx,%rax,8), %r10
  e0044f: 80 3c 07 00                  	cmpb	$0x0, (%rdi,%rax)
  e00453: 75 05                        	jne	0xe0045a <select_projection+0x1a>
  e00455: 4d 89 d3                     	movq	%r10, %r11
  e00458: eb 03                        	jmp	0xe0045d <select_projection+0x1d>
  e0045a: 4d 89 cb                     	movq	%r9, %r11
  e0045d: 4c 89 1c c1                  	movq	%r11, (%rcx,%rax,8)
  e00461: 48 ff c0                     	incq	%rax
  e00464: 4c 39 c0                     	cmpq	%r8, %rax
  e00467: 75 de                        	jne	0xe00447 <select_projection+0x7>
  e00469: c3                           	retq
