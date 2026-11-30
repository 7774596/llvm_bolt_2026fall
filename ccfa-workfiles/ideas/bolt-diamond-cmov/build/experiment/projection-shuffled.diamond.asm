
/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/experiment/projection-shuffled.diamond:	file format elf64-x86-64

Disassembly of section .text:

0000000000e00440 <select_projection>:
  e00440: 4d 85 c0                     	testq	%r8, %r8
  e00443: 74 21                        	je	0xe00466 <select_projection+0x26>
  e00445: 31 c0                        	xorl	%eax, %eax
  e00447: 4c 8b 0c c6                  	movq	(%rsi,%rax,8), %r9
  e0044b: 4c 8b 14 c2                  	movq	(%rdx,%rax,8), %r10
  e0044f: 80 3c 07 00                  	cmpb	$0x0, (%rdi,%rax)
  e00453: 4d 89 d3                     	movq	%r10, %r11
  e00456: 4d 0f 45 d9                  	cmovneq	%r9, %r11
  e0045a: 4c 89 1c c1                  	movq	%r11, (%rcx,%rax,8)
  e0045e: 48 ff c0                     	incq	%rax
  e00461: 4c 39 c0                     	cmpq	%r8, %rax
  e00464: 75 e1                        	jne	0xe00447 <select_projection+0x7>
  e00466: c3                           	retq
