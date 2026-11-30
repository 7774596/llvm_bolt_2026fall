# objdump -d --disassemble=select_scalar /data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/scalar-shuffled/on

/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/scalar-shuffled/on:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000e00440 <select_scalar>:
  e00440:	85 ff                	test   %edi,%edi
  e00442:	48 89 d0             	mov    %rdx,%rax
  e00445:	48 0f 45 c6          	cmovne %rsi,%rax
  e00449:	c3                   	ret    

Disassembly of section .text.cold:
