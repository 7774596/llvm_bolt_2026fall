# objdump -d --disassemble=select_projection /data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/projection-shuffled/on

/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/projection-shuffled/on:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000e00440 <select_projection>:
  e00440:	4d 85 c0             	test   %r8,%r8
  e00443:	74 21                	je     e00466 <select_projection+0x26>
  e00445:	31 c0                	xor    %eax,%eax
  e00447:	4c 8b 0c c6          	mov    (%rsi,%rax,8),%r9
  e0044b:	4c 8b 14 c2          	mov    (%rdx,%rax,8),%r10
  e0044f:	80 3c 07 00          	cmpb   $0x0,(%rdi,%rax,1)
  e00453:	4d 89 d3             	mov    %r10,%r11
  e00456:	4d 0f 45 d9          	cmovne %r9,%r11
  e0045a:	4c 89 1c c1          	mov    %r11,(%rcx,%rax,8)
  e0045e:	48 ff c0             	inc    %rax
  e00461:	4c 39 c0             	cmp    %r8,%rax
  e00464:	75 e1                	jne    e00447 <select_projection+0x7>
  e00466:	c3                   	ret    

Disassembly of section .text.cold:
