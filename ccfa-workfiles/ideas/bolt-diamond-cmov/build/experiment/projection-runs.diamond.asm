
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/experiment/projection-runs.diamond:	file format elf64-x86-64

Disassembly of section .text:

0000000000e00480 <select_projection>:
  e00480: 4d 85 c0                     	testq	%r8, %r8
  e00483: 74 24                        	je	0xe004a9 <select_projection+0x29>
  e00485: 31 c0                        	xorl	%eax, %eax
  e00487: 4c 8b 0c c6                  	movq	(%rsi,%rax,8), %r9
  e0048b: 4c 8b 14 c2                  	movq	(%rdx,%rax,8), %r10
  e0048f: 80 3c 07 00                  	cmpb	$0x0, (%rdi,%rax)
  e00493: 75 05                        	jne	0xe0049a <select_projection+0x1a>
  e00495: 4d 89 d3                     	movq	%r10, %r11
  e00498: eb 03                        	jmp	0xe0049d <select_projection+0x1d>
  e0049a: 4d 89 cb                     	movq	%r9, %r11
  e0049d: 4c 89 1c c1                  	movq	%r11, (%rcx,%rax,8)
  e004a1: 48 ff c0                     	incq	%rax
  e004a4: 4c 39 c0                     	cmpq	%r8, %rax
  e004a7: 75 de                        	jne	0xe00487 <select_projection+0x7>
  e004a9: c3                           	retq
