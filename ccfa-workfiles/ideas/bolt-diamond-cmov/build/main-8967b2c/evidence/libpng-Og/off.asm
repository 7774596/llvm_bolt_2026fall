# objdump -d --disassemble=png_setup_paeth_row /data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/libpng-Og/off

/data/sza/llvm-bolt/ccfa-workfiles/ideas/bolt-diamond-cmov/build/main-8967b2c/evidence/libpng-Og/off:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000805b80 <png_setup_paeth_row>:
  805b80:	41 57                	push   %r15
  805b82:	41 56                	push   %r14
  805b84:	41 55                	push   %r13
  805b86:	41 54                	push   %r12
  805b88:	55                   	push   %rbp
  805b89:	53                   	push   %rbx
  805b8a:	41 89 f2             	mov    %esi,%r10d
  805b8d:	49 89 d5             	mov    %rdx,%r13
  805b90:	48 89 4c 24 f8       	mov    %rcx,-0x8(%rsp)
  805b95:	48 8b 87 30 02 00 00 	mov    0x230(%rdi),%rax
  805b9c:	c6 00 04             	movb   $0x4,(%rax)
  805b9f:	48 8b 87 28 02 00 00 	mov    0x228(%rdi),%rax
  805ba6:	48 8d 50 01          	lea    0x1(%rax),%rdx
  805baa:	48 8b 87 30 02 00 00 	mov    0x230(%rdi),%rax
  805bb1:	48 8d 48 01          	lea    0x1(%rax),%rcx
  805bb5:	48 8b 87 20 02 00 00 	mov    0x220(%rdi),%rax
  805bbc:	4c 8d 48 01          	lea    0x1(%rax),%r9
  805bc0:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  805bc6:	be 00 00 00 00       	mov    $0x0,%esi
  805bcb:	eb 17                	jmp    805be4 <png_setup_paeth_row+0x64>
  805bcd:	b8 00 01 00 00       	mov    $0x100,%eax
  805bd2:	29 c8                	sub    %ecx,%eax
  805bd4:	49 01 c0             	add    %rax,%r8
  805bd7:	48 83 c6 01          	add    $0x1,%rsi
  805bdb:	49 89 d9             	mov    %rbx,%r9
  805bde:	48 89 d1             	mov    %rdx,%rcx
  805be1:	4c 89 da             	mov    %r11,%rdx
  805be4:	44 89 d0             	mov    %r10d,%eax
  805be7:	48 39 c6             	cmp    %rax,%rsi
  805bea:	73 1e                	jae    805c0a <png_setup_paeth_row+0x8a>
  805bec:	4c 8d 5a 01          	lea    0x1(%rdx),%r11
  805bf0:	0f b6 02             	movzbl (%rdx),%eax
  805bf3:	49 8d 59 01          	lea    0x1(%r9),%rbx
  805bf7:	48 8d 51 01          	lea    0x1(%rcx),%rdx
  805bfb:	41 2a 01             	sub    (%r9),%al
  805bfe:	88 01                	mov    %al,(%rcx)
  805c00:	0f b6 c8             	movzbl %al,%ecx
  805c03:	78 c8                	js     805bcd <png_setup_paeth_row+0x4d>
  805c05:	0f b6 c0             	movzbl %al,%eax
  805c08:	eb ca                	jmp    805bd4 <png_setup_paeth_row+0x54>
  805c0a:	48 8b 87 28 02 00 00 	mov    0x228(%rdi),%rax
  805c11:	48 83 c0 01          	add    $0x1,%rax
  805c15:	4c 8b 97 20 02 00 00 	mov    0x220(%rdi),%r10
  805c1c:	49 83 c2 01          	add    $0x1,%r10
  805c20:	eb 42                	jmp    805c64 <png_setup_paeth_row+0xe4>
  805c22:	45 89 da             	mov    %r11d,%r10d
  805c25:	48 8d 7a 01          	lea    0x1(%rdx),%rdi
  805c29:	0f b6 02             	movzbl (%rdx),%eax
  805c2c:	48 8d 51 01          	lea    0x1(%rcx),%rdx
  805c30:	44 29 d0             	sub    %r10d,%eax
  805c33:	88 01                	mov    %al,(%rcx)
  805c35:	0f b6 c8             	movzbl %al,%ecx
  805c38:	84 c0                	test   %al,%al
  805c3a:	0f 88 8e 00 00 00    	js     805cce <png_setup_paeth_row+0x14e>
  805c40:	0f b6 c0             	movzbl %al,%eax
  805c43:	49 01 c0             	add    %rax,%r8
  805c46:	4c 39 44 24 f8       	cmp    %r8,-0x8(%rsp)
  805c4b:	0f 82 89 00 00 00    	jb     805cda <png_setup_paeth_row+0x15a>
  805c51:	48 83 c6 01          	add    $0x1,%rsi
  805c55:	4c 89 f0             	mov    %r14,%rax
  805c58:	4d 89 e2             	mov    %r12,%r10
  805c5b:	49 89 e9             	mov    %rbp,%r9
  805c5e:	48 89 d1             	mov    %rdx,%rcx
  805c61:	48 89 fa             	mov    %rdi,%rdx
  805c64:	4c 39 ee             	cmp    %r13,%rsi
  805c67:	73 71                	jae    805cda <png_setup_paeth_row+0x15a>
  805c69:	49 8d 69 01          	lea    0x1(%r9),%rbp
  805c6d:	41 0f b6 19          	movzbl (%r9),%ebx
  805c71:	4d 8d 62 01          	lea    0x1(%r10),%r12
  805c75:	45 0f b6 1a          	movzbl (%r10),%r11d
  805c79:	4c 8d 70 01          	lea    0x1(%rax),%r14
  805c7d:	44 0f b6 10          	movzbl (%rax),%r10d
  805c81:	89 d8                	mov    %ebx,%eax
  805c83:	44 29 d8             	sub    %r11d,%eax
  805c86:	45 89 d7             	mov    %r10d,%r15d
  805c89:	45 29 df             	sub    %r11d,%r15d
  805c8c:	41 89 c1             	mov    %eax,%r9d
  805c8f:	41 f7 d9             	neg    %r9d
  805c92:	44 0f 48 c8          	cmovs  %eax,%r9d
  805c96:	44 89 ff             	mov    %r15d,%edi
  805c99:	f7 df                	neg    %edi
  805c9b:	41 0f 48 ff          	cmovs  %r15d,%edi
  805c9f:	44 01 f8             	add    %r15d,%eax
  805ca2:	41 89 c7             	mov    %eax,%r15d
  805ca5:	41 f7 df             	neg    %r15d
  805ca8:	41 0f 49 c7          	cmovns %r15d,%eax
  805cac:	39 c7                	cmp    %eax,%edi
  805cae:	41 89 c7             	mov    %eax,%r15d
  805cb1:	44 0f 4e ff          	cmovle %edi,%r15d
  805cb5:	45 39 cf             	cmp    %r9d,%r15d
  805cb8:	0f 8d 67 ff ff ff    	jge    805c25 <png_setup_paeth_row+0xa5>
  805cbe:	39 c7                	cmp    %eax,%edi
  805cc0:	0f 8f 5c ff ff ff    	jg     805c22 <png_setup_paeth_row+0xa2>
  805cc6:	41 89 da             	mov    %ebx,%r10d
  805cc9:	e9 57 ff ff ff       	jmp    805c25 <png_setup_paeth_row+0xa5>
  805cce:	b8 00 01 00 00       	mov    $0x100,%eax
  805cd3:	29 c8                	sub    %ecx,%eax
  805cd5:	e9 69 ff ff ff       	jmp    805c43 <png_setup_paeth_row+0xc3>
  805cda:	4c 89 c0             	mov    %r8,%rax
  805cdd:	5b                   	pop    %rbx
  805cde:	5d                   	pop    %rbp
  805cdf:	41 5c                	pop    %r12
  805ce1:	41 5d                	pop    %r13
  805ce3:	41 5e                	pop    %r14
  805ce5:	41 5f                	pop    %r15
  805ce7:	c3                   	ret    

Disassembly of section .text.cold:
