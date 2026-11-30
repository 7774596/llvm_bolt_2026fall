# objdump -d --disassemble=select_projection /data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/projection-shuffled/off

/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/projection-shuffled/off:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000e00440 <select_projection>:
  e00440:	4d 85 c0             	test   %r8,%r8
  e00443:	74 24                	je     e00469 <select_projection+0x29>
  e00445:	31 c0                	xor    %eax,%eax
  e00447:	4c 8b 0c c6          	mov    (%rsi,%rax,8),%r9
  e0044b:	4c 8b 14 c2          	mov    (%rdx,%rax,8),%r10
  e0044f:	80 3c 07 00          	cmpb   $0x0,(%rdi,%rax,1)
  e00453:	75 05                	jne    e0045a <select_projection+0x1a>
  e00455:	4d 89 d3             	mov    %r10,%r11
  e00458:	eb 03                	jmp    e0045d <select_projection+0x1d>
  e0045a:	4d 89 cb             	mov    %r9,%r11
  e0045d:	4c 89 1c c1          	mov    %r11,(%rcx,%rax,8)
  e00461:	48 ff c0             	inc    %rax
  e00464:	4c 39 c0             	cmp    %r8,%rax
  e00467:	75 de                	jne    e00447 <select_projection+0x7>
  e00469:	c3                   	ret    

Disassembly of section .text.cold:
