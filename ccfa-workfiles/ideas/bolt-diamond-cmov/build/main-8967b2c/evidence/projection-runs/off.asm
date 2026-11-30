# objdump -d --disassemble=select_projection /data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/projection-runs/off

/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/projection-runs/off:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000e00480 <select_projection>:
  e00480:	4d 85 c0             	test   %r8,%r8
  e00483:	74 24                	je     e004a9 <select_projection+0x29>
  e00485:	31 c0                	xor    %eax,%eax
  e00487:	4c 8b 0c c6          	mov    (%rsi,%rax,8),%r9
  e0048b:	4c 8b 14 c2          	mov    (%rdx,%rax,8),%r10
  e0048f:	80 3c 07 00          	cmpb   $0x0,(%rdi,%rax,1)
  e00493:	75 05                	jne    e0049a <select_projection+0x1a>
  e00495:	4d 89 d3             	mov    %r10,%r11
  e00498:	eb 03                	jmp    e0049d <select_projection+0x1d>
  e0049a:	4d 89 cb             	mov    %r9,%r11
  e0049d:	4c 89 1c c1          	mov    %r11,(%rcx,%rax,8)
  e004a1:	48 ff c0             	inc    %rax
  e004a4:	4c 39 c0             	cmp    %r8,%rax
  e004a7:	75 de                	jne    e00487 <select_projection+0x7>
  e004a9:	c3                   	ret    

Disassembly of section .text.cold:
