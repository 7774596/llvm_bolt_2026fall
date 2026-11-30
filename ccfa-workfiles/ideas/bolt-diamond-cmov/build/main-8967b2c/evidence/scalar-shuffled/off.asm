# objdump -d --disassemble=select_scalar /data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/scalar-shuffled/off

/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/scalar-shuffled/off:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000e00440 <select_scalar>:
  e00440:	85 ff                	test   %edi,%edi
  e00442:	75 05                	jne    e00449 <select_scalar+0x9>
  e00444:	48 89 d0             	mov    %rdx,%rax
  e00447:	eb 03                	jmp    e0044c <select_scalar+0xc>
  e00449:	48 89 f0             	mov    %rsi,%rax
  e0044c:	c3                   	ret    

Disassembly of section .text.cold:
