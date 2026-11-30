.text

.globl case_32_distinct_o
.type case_32_distinct_o,@function
case_32_distinct_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_o_branch: jo case_32_distinct_o_taken
case_32_distinct_o_fall:   movl %ecx, %eax
case_32_distinct_o_jump:   jmp case_32_distinct_o_join
case_32_distinct_o_taken:  movl %edx, %eax
case_32_distinct_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_o, .-case_32_distinct_o
# FDATA: 0 [unknown] 0 1 case_32_distinct_o 0 0 10000
# FDATA: 1 case_32_distinct_o #case_32_distinct_o_branch# 1 case_32_distinct_o #case_32_distinct_o_taken# 2400 5000
# FDATA: 1 case_32_distinct_o #case_32_distinct_o_branch# 1 case_32_distinct_o #case_32_distinct_o_fall# 0 5000
# FDATA: 1 case_32_distinct_o #case_32_distinct_o_jump# 1 case_32_distinct_o #case_32_distinct_o_join# 0 5000

.globl case_32_distinct_no
.type case_32_distinct_no,@function
case_32_distinct_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_no_branch: jno case_32_distinct_no_taken
case_32_distinct_no_fall:   movl %ecx, %eax
case_32_distinct_no_jump:   jmp case_32_distinct_no_join
case_32_distinct_no_taken:  movl %edx, %eax
case_32_distinct_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_no, .-case_32_distinct_no
# FDATA: 0 [unknown] 0 1 case_32_distinct_no 0 0 10000
# FDATA: 1 case_32_distinct_no #case_32_distinct_no_branch# 1 case_32_distinct_no #case_32_distinct_no_taken# 2400 5000
# FDATA: 1 case_32_distinct_no #case_32_distinct_no_branch# 1 case_32_distinct_no #case_32_distinct_no_fall# 0 5000
# FDATA: 1 case_32_distinct_no #case_32_distinct_no_jump# 1 case_32_distinct_no #case_32_distinct_no_join# 0 5000

.globl case_32_distinct_b
.type case_32_distinct_b,@function
case_32_distinct_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_b_branch: jb case_32_distinct_b_taken
case_32_distinct_b_fall:   movl %ecx, %eax
case_32_distinct_b_jump:   jmp case_32_distinct_b_join
case_32_distinct_b_taken:  movl %edx, %eax
case_32_distinct_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_b, .-case_32_distinct_b
# FDATA: 0 [unknown] 0 1 case_32_distinct_b 0 0 10000
# FDATA: 1 case_32_distinct_b #case_32_distinct_b_branch# 1 case_32_distinct_b #case_32_distinct_b_taken# 2400 5000
# FDATA: 1 case_32_distinct_b #case_32_distinct_b_branch# 1 case_32_distinct_b #case_32_distinct_b_fall# 0 5000
# FDATA: 1 case_32_distinct_b #case_32_distinct_b_jump# 1 case_32_distinct_b #case_32_distinct_b_join# 0 5000

.globl case_32_distinct_ae
.type case_32_distinct_ae,@function
case_32_distinct_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_ae_branch: jae case_32_distinct_ae_taken
case_32_distinct_ae_fall:   movl %ecx, %eax
case_32_distinct_ae_jump:   jmp case_32_distinct_ae_join
case_32_distinct_ae_taken:  movl %edx, %eax
case_32_distinct_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_ae, .-case_32_distinct_ae
# FDATA: 0 [unknown] 0 1 case_32_distinct_ae 0 0 10000
# FDATA: 1 case_32_distinct_ae #case_32_distinct_ae_branch# 1 case_32_distinct_ae #case_32_distinct_ae_taken# 2400 5000
# FDATA: 1 case_32_distinct_ae #case_32_distinct_ae_branch# 1 case_32_distinct_ae #case_32_distinct_ae_fall# 0 5000
# FDATA: 1 case_32_distinct_ae #case_32_distinct_ae_jump# 1 case_32_distinct_ae #case_32_distinct_ae_join# 0 5000

.globl case_32_distinct_e
.type case_32_distinct_e,@function
case_32_distinct_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_e_branch: je case_32_distinct_e_taken
case_32_distinct_e_fall:   movl %ecx, %eax
case_32_distinct_e_jump:   jmp case_32_distinct_e_join
case_32_distinct_e_taken:  movl %edx, %eax
case_32_distinct_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_e, .-case_32_distinct_e
# FDATA: 0 [unknown] 0 1 case_32_distinct_e 0 0 10000
# FDATA: 1 case_32_distinct_e #case_32_distinct_e_branch# 1 case_32_distinct_e #case_32_distinct_e_taken# 2400 5000
# FDATA: 1 case_32_distinct_e #case_32_distinct_e_branch# 1 case_32_distinct_e #case_32_distinct_e_fall# 0 5000
# FDATA: 1 case_32_distinct_e #case_32_distinct_e_jump# 1 case_32_distinct_e #case_32_distinct_e_join# 0 5000

.globl case_32_distinct_ne
.type case_32_distinct_ne,@function
case_32_distinct_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_ne_branch: jne case_32_distinct_ne_taken
case_32_distinct_ne_fall:   movl %ecx, %eax
case_32_distinct_ne_jump:   jmp case_32_distinct_ne_join
case_32_distinct_ne_taken:  movl %edx, %eax
case_32_distinct_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_ne, .-case_32_distinct_ne
# FDATA: 0 [unknown] 0 1 case_32_distinct_ne 0 0 10000
# FDATA: 1 case_32_distinct_ne #case_32_distinct_ne_branch# 1 case_32_distinct_ne #case_32_distinct_ne_taken# 2400 5000
# FDATA: 1 case_32_distinct_ne #case_32_distinct_ne_branch# 1 case_32_distinct_ne #case_32_distinct_ne_fall# 0 5000
# FDATA: 1 case_32_distinct_ne #case_32_distinct_ne_jump# 1 case_32_distinct_ne #case_32_distinct_ne_join# 0 5000

.globl case_32_distinct_be
.type case_32_distinct_be,@function
case_32_distinct_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_be_branch: jbe case_32_distinct_be_taken
case_32_distinct_be_fall:   movl %ecx, %eax
case_32_distinct_be_jump:   jmp case_32_distinct_be_join
case_32_distinct_be_taken:  movl %edx, %eax
case_32_distinct_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_be, .-case_32_distinct_be
# FDATA: 0 [unknown] 0 1 case_32_distinct_be 0 0 10000
# FDATA: 1 case_32_distinct_be #case_32_distinct_be_branch# 1 case_32_distinct_be #case_32_distinct_be_taken# 2400 5000
# FDATA: 1 case_32_distinct_be #case_32_distinct_be_branch# 1 case_32_distinct_be #case_32_distinct_be_fall# 0 5000
# FDATA: 1 case_32_distinct_be #case_32_distinct_be_jump# 1 case_32_distinct_be #case_32_distinct_be_join# 0 5000

.globl case_32_distinct_a
.type case_32_distinct_a,@function
case_32_distinct_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_a_branch: ja case_32_distinct_a_taken
case_32_distinct_a_fall:   movl %ecx, %eax
case_32_distinct_a_jump:   jmp case_32_distinct_a_join
case_32_distinct_a_taken:  movl %edx, %eax
case_32_distinct_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_a, .-case_32_distinct_a
# FDATA: 0 [unknown] 0 1 case_32_distinct_a 0 0 10000
# FDATA: 1 case_32_distinct_a #case_32_distinct_a_branch# 1 case_32_distinct_a #case_32_distinct_a_taken# 2400 5000
# FDATA: 1 case_32_distinct_a #case_32_distinct_a_branch# 1 case_32_distinct_a #case_32_distinct_a_fall# 0 5000
# FDATA: 1 case_32_distinct_a #case_32_distinct_a_jump# 1 case_32_distinct_a #case_32_distinct_a_join# 0 5000

.globl case_32_distinct_s
.type case_32_distinct_s,@function
case_32_distinct_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_s_branch: js case_32_distinct_s_taken
case_32_distinct_s_fall:   movl %ecx, %eax
case_32_distinct_s_jump:   jmp case_32_distinct_s_join
case_32_distinct_s_taken:  movl %edx, %eax
case_32_distinct_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_s, .-case_32_distinct_s
# FDATA: 0 [unknown] 0 1 case_32_distinct_s 0 0 10000
# FDATA: 1 case_32_distinct_s #case_32_distinct_s_branch# 1 case_32_distinct_s #case_32_distinct_s_taken# 2400 5000
# FDATA: 1 case_32_distinct_s #case_32_distinct_s_branch# 1 case_32_distinct_s #case_32_distinct_s_fall# 0 5000
# FDATA: 1 case_32_distinct_s #case_32_distinct_s_jump# 1 case_32_distinct_s #case_32_distinct_s_join# 0 5000

.globl case_32_distinct_ns
.type case_32_distinct_ns,@function
case_32_distinct_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_ns_branch: jns case_32_distinct_ns_taken
case_32_distinct_ns_fall:   movl %ecx, %eax
case_32_distinct_ns_jump:   jmp case_32_distinct_ns_join
case_32_distinct_ns_taken:  movl %edx, %eax
case_32_distinct_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_ns, .-case_32_distinct_ns
# FDATA: 0 [unknown] 0 1 case_32_distinct_ns 0 0 10000
# FDATA: 1 case_32_distinct_ns #case_32_distinct_ns_branch# 1 case_32_distinct_ns #case_32_distinct_ns_taken# 2400 5000
# FDATA: 1 case_32_distinct_ns #case_32_distinct_ns_branch# 1 case_32_distinct_ns #case_32_distinct_ns_fall# 0 5000
# FDATA: 1 case_32_distinct_ns #case_32_distinct_ns_jump# 1 case_32_distinct_ns #case_32_distinct_ns_join# 0 5000

.globl case_32_distinct_p
.type case_32_distinct_p,@function
case_32_distinct_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_p_branch: jp case_32_distinct_p_taken
case_32_distinct_p_fall:   movl %ecx, %eax
case_32_distinct_p_jump:   jmp case_32_distinct_p_join
case_32_distinct_p_taken:  movl %edx, %eax
case_32_distinct_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_p, .-case_32_distinct_p
# FDATA: 0 [unknown] 0 1 case_32_distinct_p 0 0 10000
# FDATA: 1 case_32_distinct_p #case_32_distinct_p_branch# 1 case_32_distinct_p #case_32_distinct_p_taken# 2400 5000
# FDATA: 1 case_32_distinct_p #case_32_distinct_p_branch# 1 case_32_distinct_p #case_32_distinct_p_fall# 0 5000
# FDATA: 1 case_32_distinct_p #case_32_distinct_p_jump# 1 case_32_distinct_p #case_32_distinct_p_join# 0 5000

.globl case_32_distinct_np
.type case_32_distinct_np,@function
case_32_distinct_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_np_branch: jnp case_32_distinct_np_taken
case_32_distinct_np_fall:   movl %ecx, %eax
case_32_distinct_np_jump:   jmp case_32_distinct_np_join
case_32_distinct_np_taken:  movl %edx, %eax
case_32_distinct_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_np, .-case_32_distinct_np
# FDATA: 0 [unknown] 0 1 case_32_distinct_np 0 0 10000
# FDATA: 1 case_32_distinct_np #case_32_distinct_np_branch# 1 case_32_distinct_np #case_32_distinct_np_taken# 2400 5000
# FDATA: 1 case_32_distinct_np #case_32_distinct_np_branch# 1 case_32_distinct_np #case_32_distinct_np_fall# 0 5000
# FDATA: 1 case_32_distinct_np #case_32_distinct_np_jump# 1 case_32_distinct_np #case_32_distinct_np_join# 0 5000

.globl case_32_distinct_l
.type case_32_distinct_l,@function
case_32_distinct_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_l_branch: jl case_32_distinct_l_taken
case_32_distinct_l_fall:   movl %ecx, %eax
case_32_distinct_l_jump:   jmp case_32_distinct_l_join
case_32_distinct_l_taken:  movl %edx, %eax
case_32_distinct_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_l, .-case_32_distinct_l
# FDATA: 0 [unknown] 0 1 case_32_distinct_l 0 0 10000
# FDATA: 1 case_32_distinct_l #case_32_distinct_l_branch# 1 case_32_distinct_l #case_32_distinct_l_taken# 2400 5000
# FDATA: 1 case_32_distinct_l #case_32_distinct_l_branch# 1 case_32_distinct_l #case_32_distinct_l_fall# 0 5000
# FDATA: 1 case_32_distinct_l #case_32_distinct_l_jump# 1 case_32_distinct_l #case_32_distinct_l_join# 0 5000

.globl case_32_distinct_ge
.type case_32_distinct_ge,@function
case_32_distinct_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_ge_branch: jge case_32_distinct_ge_taken
case_32_distinct_ge_fall:   movl %ecx, %eax
case_32_distinct_ge_jump:   jmp case_32_distinct_ge_join
case_32_distinct_ge_taken:  movl %edx, %eax
case_32_distinct_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_ge, .-case_32_distinct_ge
# FDATA: 0 [unknown] 0 1 case_32_distinct_ge 0 0 10000
# FDATA: 1 case_32_distinct_ge #case_32_distinct_ge_branch# 1 case_32_distinct_ge #case_32_distinct_ge_taken# 2400 5000
# FDATA: 1 case_32_distinct_ge #case_32_distinct_ge_branch# 1 case_32_distinct_ge #case_32_distinct_ge_fall# 0 5000
# FDATA: 1 case_32_distinct_ge #case_32_distinct_ge_jump# 1 case_32_distinct_ge #case_32_distinct_ge_join# 0 5000

.globl case_32_distinct_le
.type case_32_distinct_le,@function
case_32_distinct_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_le_branch: jle case_32_distinct_le_taken
case_32_distinct_le_fall:   movl %ecx, %eax
case_32_distinct_le_jump:   jmp case_32_distinct_le_join
case_32_distinct_le_taken:  movl %edx, %eax
case_32_distinct_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_le, .-case_32_distinct_le
# FDATA: 0 [unknown] 0 1 case_32_distinct_le 0 0 10000
# FDATA: 1 case_32_distinct_le #case_32_distinct_le_branch# 1 case_32_distinct_le #case_32_distinct_le_taken# 2400 5000
# FDATA: 1 case_32_distinct_le #case_32_distinct_le_branch# 1 case_32_distinct_le #case_32_distinct_le_fall# 0 5000
# FDATA: 1 case_32_distinct_le #case_32_distinct_le_jump# 1 case_32_distinct_le #case_32_distinct_le_join# 0 5000

.globl case_32_distinct_g
.type case_32_distinct_g,@function
case_32_distinct_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_distinct_g_branch: jg case_32_distinct_g_taken
case_32_distinct_g_fall:   movl %ecx, %eax
case_32_distinct_g_jump:   jmp case_32_distinct_g_join
case_32_distinct_g_taken:  movl %edx, %eax
case_32_distinct_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_distinct_g, .-case_32_distinct_g
# FDATA: 0 [unknown] 0 1 case_32_distinct_g 0 0 10000
# FDATA: 1 case_32_distinct_g #case_32_distinct_g_branch# 1 case_32_distinct_g #case_32_distinct_g_taken# 2400 5000
# FDATA: 1 case_32_distinct_g #case_32_distinct_g_branch# 1 case_32_distinct_g #case_32_distinct_g_fall# 0 5000
# FDATA: 1 case_32_distinct_g #case_32_distinct_g_jump# 1 case_32_distinct_g #case_32_distinct_g_join# 0 5000

.globl case_32_taken_self_o
.type case_32_taken_self_o,@function
case_32_taken_self_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_o_branch: jo case_32_taken_self_o_taken
case_32_taken_self_o_fall:   movl %ecx, %eax
case_32_taken_self_o_jump:   jmp case_32_taken_self_o_join
case_32_taken_self_o_taken:  movl %eax, %eax
case_32_taken_self_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_o, .-case_32_taken_self_o
# FDATA: 0 [unknown] 0 1 case_32_taken_self_o 0 0 10000
# FDATA: 1 case_32_taken_self_o #case_32_taken_self_o_branch# 1 case_32_taken_self_o #case_32_taken_self_o_taken# 2400 5000
# FDATA: 1 case_32_taken_self_o #case_32_taken_self_o_branch# 1 case_32_taken_self_o #case_32_taken_self_o_fall# 0 5000
# FDATA: 1 case_32_taken_self_o #case_32_taken_self_o_jump# 1 case_32_taken_self_o #case_32_taken_self_o_join# 0 5000

.globl case_32_taken_self_no
.type case_32_taken_self_no,@function
case_32_taken_self_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_no_branch: jno case_32_taken_self_no_taken
case_32_taken_self_no_fall:   movl %ecx, %eax
case_32_taken_self_no_jump:   jmp case_32_taken_self_no_join
case_32_taken_self_no_taken:  movl %eax, %eax
case_32_taken_self_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_no, .-case_32_taken_self_no
# FDATA: 0 [unknown] 0 1 case_32_taken_self_no 0 0 10000
# FDATA: 1 case_32_taken_self_no #case_32_taken_self_no_branch# 1 case_32_taken_self_no #case_32_taken_self_no_taken# 2400 5000
# FDATA: 1 case_32_taken_self_no #case_32_taken_self_no_branch# 1 case_32_taken_self_no #case_32_taken_self_no_fall# 0 5000
# FDATA: 1 case_32_taken_self_no #case_32_taken_self_no_jump# 1 case_32_taken_self_no #case_32_taken_self_no_join# 0 5000

.globl case_32_taken_self_b
.type case_32_taken_self_b,@function
case_32_taken_self_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_b_branch: jb case_32_taken_self_b_taken
case_32_taken_self_b_fall:   movl %ecx, %eax
case_32_taken_self_b_jump:   jmp case_32_taken_self_b_join
case_32_taken_self_b_taken:  movl %eax, %eax
case_32_taken_self_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_b, .-case_32_taken_self_b
# FDATA: 0 [unknown] 0 1 case_32_taken_self_b 0 0 10000
# FDATA: 1 case_32_taken_self_b #case_32_taken_self_b_branch# 1 case_32_taken_self_b #case_32_taken_self_b_taken# 2400 5000
# FDATA: 1 case_32_taken_self_b #case_32_taken_self_b_branch# 1 case_32_taken_self_b #case_32_taken_self_b_fall# 0 5000
# FDATA: 1 case_32_taken_self_b #case_32_taken_self_b_jump# 1 case_32_taken_self_b #case_32_taken_self_b_join# 0 5000

.globl case_32_taken_self_ae
.type case_32_taken_self_ae,@function
case_32_taken_self_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_ae_branch: jae case_32_taken_self_ae_taken
case_32_taken_self_ae_fall:   movl %ecx, %eax
case_32_taken_self_ae_jump:   jmp case_32_taken_self_ae_join
case_32_taken_self_ae_taken:  movl %eax, %eax
case_32_taken_self_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_ae, .-case_32_taken_self_ae
# FDATA: 0 [unknown] 0 1 case_32_taken_self_ae 0 0 10000
# FDATA: 1 case_32_taken_self_ae #case_32_taken_self_ae_branch# 1 case_32_taken_self_ae #case_32_taken_self_ae_taken# 2400 5000
# FDATA: 1 case_32_taken_self_ae #case_32_taken_self_ae_branch# 1 case_32_taken_self_ae #case_32_taken_self_ae_fall# 0 5000
# FDATA: 1 case_32_taken_self_ae #case_32_taken_self_ae_jump# 1 case_32_taken_self_ae #case_32_taken_self_ae_join# 0 5000

.globl case_32_taken_self_e
.type case_32_taken_self_e,@function
case_32_taken_self_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_e_branch: je case_32_taken_self_e_taken
case_32_taken_self_e_fall:   movl %ecx, %eax
case_32_taken_self_e_jump:   jmp case_32_taken_self_e_join
case_32_taken_self_e_taken:  movl %eax, %eax
case_32_taken_self_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_e, .-case_32_taken_self_e
# FDATA: 0 [unknown] 0 1 case_32_taken_self_e 0 0 10000
# FDATA: 1 case_32_taken_self_e #case_32_taken_self_e_branch# 1 case_32_taken_self_e #case_32_taken_self_e_taken# 2400 5000
# FDATA: 1 case_32_taken_self_e #case_32_taken_self_e_branch# 1 case_32_taken_self_e #case_32_taken_self_e_fall# 0 5000
# FDATA: 1 case_32_taken_self_e #case_32_taken_self_e_jump# 1 case_32_taken_self_e #case_32_taken_self_e_join# 0 5000

.globl case_32_taken_self_ne
.type case_32_taken_self_ne,@function
case_32_taken_self_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_ne_branch: jne case_32_taken_self_ne_taken
case_32_taken_self_ne_fall:   movl %ecx, %eax
case_32_taken_self_ne_jump:   jmp case_32_taken_self_ne_join
case_32_taken_self_ne_taken:  movl %eax, %eax
case_32_taken_self_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_ne, .-case_32_taken_self_ne
# FDATA: 0 [unknown] 0 1 case_32_taken_self_ne 0 0 10000
# FDATA: 1 case_32_taken_self_ne #case_32_taken_self_ne_branch# 1 case_32_taken_self_ne #case_32_taken_self_ne_taken# 2400 5000
# FDATA: 1 case_32_taken_self_ne #case_32_taken_self_ne_branch# 1 case_32_taken_self_ne #case_32_taken_self_ne_fall# 0 5000
# FDATA: 1 case_32_taken_self_ne #case_32_taken_self_ne_jump# 1 case_32_taken_self_ne #case_32_taken_self_ne_join# 0 5000

.globl case_32_taken_self_be
.type case_32_taken_self_be,@function
case_32_taken_self_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_be_branch: jbe case_32_taken_self_be_taken
case_32_taken_self_be_fall:   movl %ecx, %eax
case_32_taken_self_be_jump:   jmp case_32_taken_self_be_join
case_32_taken_self_be_taken:  movl %eax, %eax
case_32_taken_self_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_be, .-case_32_taken_self_be
# FDATA: 0 [unknown] 0 1 case_32_taken_self_be 0 0 10000
# FDATA: 1 case_32_taken_self_be #case_32_taken_self_be_branch# 1 case_32_taken_self_be #case_32_taken_self_be_taken# 2400 5000
# FDATA: 1 case_32_taken_self_be #case_32_taken_self_be_branch# 1 case_32_taken_self_be #case_32_taken_self_be_fall# 0 5000
# FDATA: 1 case_32_taken_self_be #case_32_taken_self_be_jump# 1 case_32_taken_self_be #case_32_taken_self_be_join# 0 5000

.globl case_32_taken_self_a
.type case_32_taken_self_a,@function
case_32_taken_self_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_a_branch: ja case_32_taken_self_a_taken
case_32_taken_self_a_fall:   movl %ecx, %eax
case_32_taken_self_a_jump:   jmp case_32_taken_self_a_join
case_32_taken_self_a_taken:  movl %eax, %eax
case_32_taken_self_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_a, .-case_32_taken_self_a
# FDATA: 0 [unknown] 0 1 case_32_taken_self_a 0 0 10000
# FDATA: 1 case_32_taken_self_a #case_32_taken_self_a_branch# 1 case_32_taken_self_a #case_32_taken_self_a_taken# 2400 5000
# FDATA: 1 case_32_taken_self_a #case_32_taken_self_a_branch# 1 case_32_taken_self_a #case_32_taken_self_a_fall# 0 5000
# FDATA: 1 case_32_taken_self_a #case_32_taken_self_a_jump# 1 case_32_taken_self_a #case_32_taken_self_a_join# 0 5000

.globl case_32_taken_self_s
.type case_32_taken_self_s,@function
case_32_taken_self_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_s_branch: js case_32_taken_self_s_taken
case_32_taken_self_s_fall:   movl %ecx, %eax
case_32_taken_self_s_jump:   jmp case_32_taken_self_s_join
case_32_taken_self_s_taken:  movl %eax, %eax
case_32_taken_self_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_s, .-case_32_taken_self_s
# FDATA: 0 [unknown] 0 1 case_32_taken_self_s 0 0 10000
# FDATA: 1 case_32_taken_self_s #case_32_taken_self_s_branch# 1 case_32_taken_self_s #case_32_taken_self_s_taken# 2400 5000
# FDATA: 1 case_32_taken_self_s #case_32_taken_self_s_branch# 1 case_32_taken_self_s #case_32_taken_self_s_fall# 0 5000
# FDATA: 1 case_32_taken_self_s #case_32_taken_self_s_jump# 1 case_32_taken_self_s #case_32_taken_self_s_join# 0 5000

.globl case_32_taken_self_ns
.type case_32_taken_self_ns,@function
case_32_taken_self_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_ns_branch: jns case_32_taken_self_ns_taken
case_32_taken_self_ns_fall:   movl %ecx, %eax
case_32_taken_self_ns_jump:   jmp case_32_taken_self_ns_join
case_32_taken_self_ns_taken:  movl %eax, %eax
case_32_taken_self_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_ns, .-case_32_taken_self_ns
# FDATA: 0 [unknown] 0 1 case_32_taken_self_ns 0 0 10000
# FDATA: 1 case_32_taken_self_ns #case_32_taken_self_ns_branch# 1 case_32_taken_self_ns #case_32_taken_self_ns_taken# 2400 5000
# FDATA: 1 case_32_taken_self_ns #case_32_taken_self_ns_branch# 1 case_32_taken_self_ns #case_32_taken_self_ns_fall# 0 5000
# FDATA: 1 case_32_taken_self_ns #case_32_taken_self_ns_jump# 1 case_32_taken_self_ns #case_32_taken_self_ns_join# 0 5000

.globl case_32_taken_self_p
.type case_32_taken_self_p,@function
case_32_taken_self_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_p_branch: jp case_32_taken_self_p_taken
case_32_taken_self_p_fall:   movl %ecx, %eax
case_32_taken_self_p_jump:   jmp case_32_taken_self_p_join
case_32_taken_self_p_taken:  movl %eax, %eax
case_32_taken_self_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_p, .-case_32_taken_self_p
# FDATA: 0 [unknown] 0 1 case_32_taken_self_p 0 0 10000
# FDATA: 1 case_32_taken_self_p #case_32_taken_self_p_branch# 1 case_32_taken_self_p #case_32_taken_self_p_taken# 2400 5000
# FDATA: 1 case_32_taken_self_p #case_32_taken_self_p_branch# 1 case_32_taken_self_p #case_32_taken_self_p_fall# 0 5000
# FDATA: 1 case_32_taken_self_p #case_32_taken_self_p_jump# 1 case_32_taken_self_p #case_32_taken_self_p_join# 0 5000

.globl case_32_taken_self_np
.type case_32_taken_self_np,@function
case_32_taken_self_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_np_branch: jnp case_32_taken_self_np_taken
case_32_taken_self_np_fall:   movl %ecx, %eax
case_32_taken_self_np_jump:   jmp case_32_taken_self_np_join
case_32_taken_self_np_taken:  movl %eax, %eax
case_32_taken_self_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_np, .-case_32_taken_self_np
# FDATA: 0 [unknown] 0 1 case_32_taken_self_np 0 0 10000
# FDATA: 1 case_32_taken_self_np #case_32_taken_self_np_branch# 1 case_32_taken_self_np #case_32_taken_self_np_taken# 2400 5000
# FDATA: 1 case_32_taken_self_np #case_32_taken_self_np_branch# 1 case_32_taken_self_np #case_32_taken_self_np_fall# 0 5000
# FDATA: 1 case_32_taken_self_np #case_32_taken_self_np_jump# 1 case_32_taken_self_np #case_32_taken_self_np_join# 0 5000

.globl case_32_taken_self_l
.type case_32_taken_self_l,@function
case_32_taken_self_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_l_branch: jl case_32_taken_self_l_taken
case_32_taken_self_l_fall:   movl %ecx, %eax
case_32_taken_self_l_jump:   jmp case_32_taken_self_l_join
case_32_taken_self_l_taken:  movl %eax, %eax
case_32_taken_self_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_l, .-case_32_taken_self_l
# FDATA: 0 [unknown] 0 1 case_32_taken_self_l 0 0 10000
# FDATA: 1 case_32_taken_self_l #case_32_taken_self_l_branch# 1 case_32_taken_self_l #case_32_taken_self_l_taken# 2400 5000
# FDATA: 1 case_32_taken_self_l #case_32_taken_self_l_branch# 1 case_32_taken_self_l #case_32_taken_self_l_fall# 0 5000
# FDATA: 1 case_32_taken_self_l #case_32_taken_self_l_jump# 1 case_32_taken_self_l #case_32_taken_self_l_join# 0 5000

.globl case_32_taken_self_ge
.type case_32_taken_self_ge,@function
case_32_taken_self_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_ge_branch: jge case_32_taken_self_ge_taken
case_32_taken_self_ge_fall:   movl %ecx, %eax
case_32_taken_self_ge_jump:   jmp case_32_taken_self_ge_join
case_32_taken_self_ge_taken:  movl %eax, %eax
case_32_taken_self_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_ge, .-case_32_taken_self_ge
# FDATA: 0 [unknown] 0 1 case_32_taken_self_ge 0 0 10000
# FDATA: 1 case_32_taken_self_ge #case_32_taken_self_ge_branch# 1 case_32_taken_self_ge #case_32_taken_self_ge_taken# 2400 5000
# FDATA: 1 case_32_taken_self_ge #case_32_taken_self_ge_branch# 1 case_32_taken_self_ge #case_32_taken_self_ge_fall# 0 5000
# FDATA: 1 case_32_taken_self_ge #case_32_taken_self_ge_jump# 1 case_32_taken_self_ge #case_32_taken_self_ge_join# 0 5000

.globl case_32_taken_self_le
.type case_32_taken_self_le,@function
case_32_taken_self_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_le_branch: jle case_32_taken_self_le_taken
case_32_taken_self_le_fall:   movl %ecx, %eax
case_32_taken_self_le_jump:   jmp case_32_taken_self_le_join
case_32_taken_self_le_taken:  movl %eax, %eax
case_32_taken_self_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_le, .-case_32_taken_self_le
# FDATA: 0 [unknown] 0 1 case_32_taken_self_le 0 0 10000
# FDATA: 1 case_32_taken_self_le #case_32_taken_self_le_branch# 1 case_32_taken_self_le #case_32_taken_self_le_taken# 2400 5000
# FDATA: 1 case_32_taken_self_le #case_32_taken_self_le_branch# 1 case_32_taken_self_le #case_32_taken_self_le_fall# 0 5000
# FDATA: 1 case_32_taken_self_le #case_32_taken_self_le_jump# 1 case_32_taken_self_le #case_32_taken_self_le_join# 0 5000

.globl case_32_taken_self_g
.type case_32_taken_self_g,@function
case_32_taken_self_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_taken_self_g_branch: jg case_32_taken_self_g_taken
case_32_taken_self_g_fall:   movl %ecx, %eax
case_32_taken_self_g_jump:   jmp case_32_taken_self_g_join
case_32_taken_self_g_taken:  movl %eax, %eax
case_32_taken_self_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_taken_self_g, .-case_32_taken_self_g
# FDATA: 0 [unknown] 0 1 case_32_taken_self_g 0 0 10000
# FDATA: 1 case_32_taken_self_g #case_32_taken_self_g_branch# 1 case_32_taken_self_g #case_32_taken_self_g_taken# 2400 5000
# FDATA: 1 case_32_taken_self_g #case_32_taken_self_g_branch# 1 case_32_taken_self_g #case_32_taken_self_g_fall# 0 5000
# FDATA: 1 case_32_taken_self_g #case_32_taken_self_g_jump# 1 case_32_taken_self_g #case_32_taken_self_g_join# 0 5000

.globl case_32_fall_self_o
.type case_32_fall_self_o,@function
case_32_fall_self_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_o_branch: jo case_32_fall_self_o_taken
case_32_fall_self_o_fall:   movl %eax, %eax
case_32_fall_self_o_jump:   jmp case_32_fall_self_o_join
case_32_fall_self_o_taken:  movl %edx, %eax
case_32_fall_self_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_o, .-case_32_fall_self_o
# FDATA: 0 [unknown] 0 1 case_32_fall_self_o 0 0 10000
# FDATA: 1 case_32_fall_self_o #case_32_fall_self_o_branch# 1 case_32_fall_self_o #case_32_fall_self_o_taken# 2400 5000
# FDATA: 1 case_32_fall_self_o #case_32_fall_self_o_branch# 1 case_32_fall_self_o #case_32_fall_self_o_fall# 0 5000
# FDATA: 1 case_32_fall_self_o #case_32_fall_self_o_jump# 1 case_32_fall_self_o #case_32_fall_self_o_join# 0 5000

.globl case_32_fall_self_no
.type case_32_fall_self_no,@function
case_32_fall_self_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_no_branch: jno case_32_fall_self_no_taken
case_32_fall_self_no_fall:   movl %eax, %eax
case_32_fall_self_no_jump:   jmp case_32_fall_self_no_join
case_32_fall_self_no_taken:  movl %edx, %eax
case_32_fall_self_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_no, .-case_32_fall_self_no
# FDATA: 0 [unknown] 0 1 case_32_fall_self_no 0 0 10000
# FDATA: 1 case_32_fall_self_no #case_32_fall_self_no_branch# 1 case_32_fall_self_no #case_32_fall_self_no_taken# 2400 5000
# FDATA: 1 case_32_fall_self_no #case_32_fall_self_no_branch# 1 case_32_fall_self_no #case_32_fall_self_no_fall# 0 5000
# FDATA: 1 case_32_fall_self_no #case_32_fall_self_no_jump# 1 case_32_fall_self_no #case_32_fall_self_no_join# 0 5000

.globl case_32_fall_self_b
.type case_32_fall_self_b,@function
case_32_fall_self_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_b_branch: jb case_32_fall_self_b_taken
case_32_fall_self_b_fall:   movl %eax, %eax
case_32_fall_self_b_jump:   jmp case_32_fall_self_b_join
case_32_fall_self_b_taken:  movl %edx, %eax
case_32_fall_self_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_b, .-case_32_fall_self_b
# FDATA: 0 [unknown] 0 1 case_32_fall_self_b 0 0 10000
# FDATA: 1 case_32_fall_self_b #case_32_fall_self_b_branch# 1 case_32_fall_self_b #case_32_fall_self_b_taken# 2400 5000
# FDATA: 1 case_32_fall_self_b #case_32_fall_self_b_branch# 1 case_32_fall_self_b #case_32_fall_self_b_fall# 0 5000
# FDATA: 1 case_32_fall_self_b #case_32_fall_self_b_jump# 1 case_32_fall_self_b #case_32_fall_self_b_join# 0 5000

.globl case_32_fall_self_ae
.type case_32_fall_self_ae,@function
case_32_fall_self_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_ae_branch: jae case_32_fall_self_ae_taken
case_32_fall_self_ae_fall:   movl %eax, %eax
case_32_fall_self_ae_jump:   jmp case_32_fall_self_ae_join
case_32_fall_self_ae_taken:  movl %edx, %eax
case_32_fall_self_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_ae, .-case_32_fall_self_ae
# FDATA: 0 [unknown] 0 1 case_32_fall_self_ae 0 0 10000
# FDATA: 1 case_32_fall_self_ae #case_32_fall_self_ae_branch# 1 case_32_fall_self_ae #case_32_fall_self_ae_taken# 2400 5000
# FDATA: 1 case_32_fall_self_ae #case_32_fall_self_ae_branch# 1 case_32_fall_self_ae #case_32_fall_self_ae_fall# 0 5000
# FDATA: 1 case_32_fall_self_ae #case_32_fall_self_ae_jump# 1 case_32_fall_self_ae #case_32_fall_self_ae_join# 0 5000

.globl case_32_fall_self_e
.type case_32_fall_self_e,@function
case_32_fall_self_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_e_branch: je case_32_fall_self_e_taken
case_32_fall_self_e_fall:   movl %eax, %eax
case_32_fall_self_e_jump:   jmp case_32_fall_self_e_join
case_32_fall_self_e_taken:  movl %edx, %eax
case_32_fall_self_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_e, .-case_32_fall_self_e
# FDATA: 0 [unknown] 0 1 case_32_fall_self_e 0 0 10000
# FDATA: 1 case_32_fall_self_e #case_32_fall_self_e_branch# 1 case_32_fall_self_e #case_32_fall_self_e_taken# 2400 5000
# FDATA: 1 case_32_fall_self_e #case_32_fall_self_e_branch# 1 case_32_fall_self_e #case_32_fall_self_e_fall# 0 5000
# FDATA: 1 case_32_fall_self_e #case_32_fall_self_e_jump# 1 case_32_fall_self_e #case_32_fall_self_e_join# 0 5000

.globl case_32_fall_self_ne
.type case_32_fall_self_ne,@function
case_32_fall_self_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_ne_branch: jne case_32_fall_self_ne_taken
case_32_fall_self_ne_fall:   movl %eax, %eax
case_32_fall_self_ne_jump:   jmp case_32_fall_self_ne_join
case_32_fall_self_ne_taken:  movl %edx, %eax
case_32_fall_self_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_ne, .-case_32_fall_self_ne
# FDATA: 0 [unknown] 0 1 case_32_fall_self_ne 0 0 10000
# FDATA: 1 case_32_fall_self_ne #case_32_fall_self_ne_branch# 1 case_32_fall_self_ne #case_32_fall_self_ne_taken# 2400 5000
# FDATA: 1 case_32_fall_self_ne #case_32_fall_self_ne_branch# 1 case_32_fall_self_ne #case_32_fall_self_ne_fall# 0 5000
# FDATA: 1 case_32_fall_self_ne #case_32_fall_self_ne_jump# 1 case_32_fall_self_ne #case_32_fall_self_ne_join# 0 5000

.globl case_32_fall_self_be
.type case_32_fall_self_be,@function
case_32_fall_self_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_be_branch: jbe case_32_fall_self_be_taken
case_32_fall_self_be_fall:   movl %eax, %eax
case_32_fall_self_be_jump:   jmp case_32_fall_self_be_join
case_32_fall_self_be_taken:  movl %edx, %eax
case_32_fall_self_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_be, .-case_32_fall_self_be
# FDATA: 0 [unknown] 0 1 case_32_fall_self_be 0 0 10000
# FDATA: 1 case_32_fall_self_be #case_32_fall_self_be_branch# 1 case_32_fall_self_be #case_32_fall_self_be_taken# 2400 5000
# FDATA: 1 case_32_fall_self_be #case_32_fall_self_be_branch# 1 case_32_fall_self_be #case_32_fall_self_be_fall# 0 5000
# FDATA: 1 case_32_fall_self_be #case_32_fall_self_be_jump# 1 case_32_fall_self_be #case_32_fall_self_be_join# 0 5000

.globl case_32_fall_self_a
.type case_32_fall_self_a,@function
case_32_fall_self_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_a_branch: ja case_32_fall_self_a_taken
case_32_fall_self_a_fall:   movl %eax, %eax
case_32_fall_self_a_jump:   jmp case_32_fall_self_a_join
case_32_fall_self_a_taken:  movl %edx, %eax
case_32_fall_self_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_a, .-case_32_fall_self_a
# FDATA: 0 [unknown] 0 1 case_32_fall_self_a 0 0 10000
# FDATA: 1 case_32_fall_self_a #case_32_fall_self_a_branch# 1 case_32_fall_self_a #case_32_fall_self_a_taken# 2400 5000
# FDATA: 1 case_32_fall_self_a #case_32_fall_self_a_branch# 1 case_32_fall_self_a #case_32_fall_self_a_fall# 0 5000
# FDATA: 1 case_32_fall_self_a #case_32_fall_self_a_jump# 1 case_32_fall_self_a #case_32_fall_self_a_join# 0 5000

.globl case_32_fall_self_s
.type case_32_fall_self_s,@function
case_32_fall_self_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_s_branch: js case_32_fall_self_s_taken
case_32_fall_self_s_fall:   movl %eax, %eax
case_32_fall_self_s_jump:   jmp case_32_fall_self_s_join
case_32_fall_self_s_taken:  movl %edx, %eax
case_32_fall_self_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_s, .-case_32_fall_self_s
# FDATA: 0 [unknown] 0 1 case_32_fall_self_s 0 0 10000
# FDATA: 1 case_32_fall_self_s #case_32_fall_self_s_branch# 1 case_32_fall_self_s #case_32_fall_self_s_taken# 2400 5000
# FDATA: 1 case_32_fall_self_s #case_32_fall_self_s_branch# 1 case_32_fall_self_s #case_32_fall_self_s_fall# 0 5000
# FDATA: 1 case_32_fall_self_s #case_32_fall_self_s_jump# 1 case_32_fall_self_s #case_32_fall_self_s_join# 0 5000

.globl case_32_fall_self_ns
.type case_32_fall_self_ns,@function
case_32_fall_self_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_ns_branch: jns case_32_fall_self_ns_taken
case_32_fall_self_ns_fall:   movl %eax, %eax
case_32_fall_self_ns_jump:   jmp case_32_fall_self_ns_join
case_32_fall_self_ns_taken:  movl %edx, %eax
case_32_fall_self_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_ns, .-case_32_fall_self_ns
# FDATA: 0 [unknown] 0 1 case_32_fall_self_ns 0 0 10000
# FDATA: 1 case_32_fall_self_ns #case_32_fall_self_ns_branch# 1 case_32_fall_self_ns #case_32_fall_self_ns_taken# 2400 5000
# FDATA: 1 case_32_fall_self_ns #case_32_fall_self_ns_branch# 1 case_32_fall_self_ns #case_32_fall_self_ns_fall# 0 5000
# FDATA: 1 case_32_fall_self_ns #case_32_fall_self_ns_jump# 1 case_32_fall_self_ns #case_32_fall_self_ns_join# 0 5000

.globl case_32_fall_self_p
.type case_32_fall_self_p,@function
case_32_fall_self_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_p_branch: jp case_32_fall_self_p_taken
case_32_fall_self_p_fall:   movl %eax, %eax
case_32_fall_self_p_jump:   jmp case_32_fall_self_p_join
case_32_fall_self_p_taken:  movl %edx, %eax
case_32_fall_self_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_p, .-case_32_fall_self_p
# FDATA: 0 [unknown] 0 1 case_32_fall_self_p 0 0 10000
# FDATA: 1 case_32_fall_self_p #case_32_fall_self_p_branch# 1 case_32_fall_self_p #case_32_fall_self_p_taken# 2400 5000
# FDATA: 1 case_32_fall_self_p #case_32_fall_self_p_branch# 1 case_32_fall_self_p #case_32_fall_self_p_fall# 0 5000
# FDATA: 1 case_32_fall_self_p #case_32_fall_self_p_jump# 1 case_32_fall_self_p #case_32_fall_self_p_join# 0 5000

.globl case_32_fall_self_np
.type case_32_fall_self_np,@function
case_32_fall_self_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_np_branch: jnp case_32_fall_self_np_taken
case_32_fall_self_np_fall:   movl %eax, %eax
case_32_fall_self_np_jump:   jmp case_32_fall_self_np_join
case_32_fall_self_np_taken:  movl %edx, %eax
case_32_fall_self_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_np, .-case_32_fall_self_np
# FDATA: 0 [unknown] 0 1 case_32_fall_self_np 0 0 10000
# FDATA: 1 case_32_fall_self_np #case_32_fall_self_np_branch# 1 case_32_fall_self_np #case_32_fall_self_np_taken# 2400 5000
# FDATA: 1 case_32_fall_self_np #case_32_fall_self_np_branch# 1 case_32_fall_self_np #case_32_fall_self_np_fall# 0 5000
# FDATA: 1 case_32_fall_self_np #case_32_fall_self_np_jump# 1 case_32_fall_self_np #case_32_fall_self_np_join# 0 5000

.globl case_32_fall_self_l
.type case_32_fall_self_l,@function
case_32_fall_self_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_l_branch: jl case_32_fall_self_l_taken
case_32_fall_self_l_fall:   movl %eax, %eax
case_32_fall_self_l_jump:   jmp case_32_fall_self_l_join
case_32_fall_self_l_taken:  movl %edx, %eax
case_32_fall_self_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_l, .-case_32_fall_self_l
# FDATA: 0 [unknown] 0 1 case_32_fall_self_l 0 0 10000
# FDATA: 1 case_32_fall_self_l #case_32_fall_self_l_branch# 1 case_32_fall_self_l #case_32_fall_self_l_taken# 2400 5000
# FDATA: 1 case_32_fall_self_l #case_32_fall_self_l_branch# 1 case_32_fall_self_l #case_32_fall_self_l_fall# 0 5000
# FDATA: 1 case_32_fall_self_l #case_32_fall_self_l_jump# 1 case_32_fall_self_l #case_32_fall_self_l_join# 0 5000

.globl case_32_fall_self_ge
.type case_32_fall_self_ge,@function
case_32_fall_self_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_ge_branch: jge case_32_fall_self_ge_taken
case_32_fall_self_ge_fall:   movl %eax, %eax
case_32_fall_self_ge_jump:   jmp case_32_fall_self_ge_join
case_32_fall_self_ge_taken:  movl %edx, %eax
case_32_fall_self_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_ge, .-case_32_fall_self_ge
# FDATA: 0 [unknown] 0 1 case_32_fall_self_ge 0 0 10000
# FDATA: 1 case_32_fall_self_ge #case_32_fall_self_ge_branch# 1 case_32_fall_self_ge #case_32_fall_self_ge_taken# 2400 5000
# FDATA: 1 case_32_fall_self_ge #case_32_fall_self_ge_branch# 1 case_32_fall_self_ge #case_32_fall_self_ge_fall# 0 5000
# FDATA: 1 case_32_fall_self_ge #case_32_fall_self_ge_jump# 1 case_32_fall_self_ge #case_32_fall_self_ge_join# 0 5000

.globl case_32_fall_self_le
.type case_32_fall_self_le,@function
case_32_fall_self_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_le_branch: jle case_32_fall_self_le_taken
case_32_fall_self_le_fall:   movl %eax, %eax
case_32_fall_self_le_jump:   jmp case_32_fall_self_le_join
case_32_fall_self_le_taken:  movl %edx, %eax
case_32_fall_self_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_le, .-case_32_fall_self_le
# FDATA: 0 [unknown] 0 1 case_32_fall_self_le 0 0 10000
# FDATA: 1 case_32_fall_self_le #case_32_fall_self_le_branch# 1 case_32_fall_self_le #case_32_fall_self_le_taken# 2400 5000
# FDATA: 1 case_32_fall_self_le #case_32_fall_self_le_branch# 1 case_32_fall_self_le #case_32_fall_self_le_fall# 0 5000
# FDATA: 1 case_32_fall_self_le #case_32_fall_self_le_jump# 1 case_32_fall_self_le #case_32_fall_self_le_join# 0 5000

.globl case_32_fall_self_g
.type case_32_fall_self_g,@function
case_32_fall_self_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_fall_self_g_branch: jg case_32_fall_self_g_taken
case_32_fall_self_g_fall:   movl %eax, %eax
case_32_fall_self_g_jump:   jmp case_32_fall_self_g_join
case_32_fall_self_g_taken:  movl %edx, %eax
case_32_fall_self_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_fall_self_g, .-case_32_fall_self_g
# FDATA: 0 [unknown] 0 1 case_32_fall_self_g 0 0 10000
# FDATA: 1 case_32_fall_self_g #case_32_fall_self_g_branch# 1 case_32_fall_self_g #case_32_fall_self_g_taken# 2400 5000
# FDATA: 1 case_32_fall_self_g #case_32_fall_self_g_branch# 1 case_32_fall_self_g #case_32_fall_self_g_fall# 0 5000
# FDATA: 1 case_32_fall_self_g #case_32_fall_self_g_jump# 1 case_32_fall_self_g #case_32_fall_self_g_join# 0 5000

.globl case_32_same_o
.type case_32_same_o,@function
case_32_same_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_o_branch: jo case_32_same_o_taken
case_32_same_o_fall:   movl %edx, %eax
case_32_same_o_jump:   jmp case_32_same_o_join
case_32_same_o_taken:  movl %edx, %eax
case_32_same_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_o, .-case_32_same_o
# FDATA: 0 [unknown] 0 1 case_32_same_o 0 0 10000
# FDATA: 1 case_32_same_o #case_32_same_o_branch# 1 case_32_same_o #case_32_same_o_taken# 2400 5000
# FDATA: 1 case_32_same_o #case_32_same_o_branch# 1 case_32_same_o #case_32_same_o_fall# 0 5000
# FDATA: 1 case_32_same_o #case_32_same_o_jump# 1 case_32_same_o #case_32_same_o_join# 0 5000

.globl case_32_same_no
.type case_32_same_no,@function
case_32_same_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_no_branch: jno case_32_same_no_taken
case_32_same_no_fall:   movl %edx, %eax
case_32_same_no_jump:   jmp case_32_same_no_join
case_32_same_no_taken:  movl %edx, %eax
case_32_same_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_no, .-case_32_same_no
# FDATA: 0 [unknown] 0 1 case_32_same_no 0 0 10000
# FDATA: 1 case_32_same_no #case_32_same_no_branch# 1 case_32_same_no #case_32_same_no_taken# 2400 5000
# FDATA: 1 case_32_same_no #case_32_same_no_branch# 1 case_32_same_no #case_32_same_no_fall# 0 5000
# FDATA: 1 case_32_same_no #case_32_same_no_jump# 1 case_32_same_no #case_32_same_no_join# 0 5000

.globl case_32_same_b
.type case_32_same_b,@function
case_32_same_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_b_branch: jb case_32_same_b_taken
case_32_same_b_fall:   movl %edx, %eax
case_32_same_b_jump:   jmp case_32_same_b_join
case_32_same_b_taken:  movl %edx, %eax
case_32_same_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_b, .-case_32_same_b
# FDATA: 0 [unknown] 0 1 case_32_same_b 0 0 10000
# FDATA: 1 case_32_same_b #case_32_same_b_branch# 1 case_32_same_b #case_32_same_b_taken# 2400 5000
# FDATA: 1 case_32_same_b #case_32_same_b_branch# 1 case_32_same_b #case_32_same_b_fall# 0 5000
# FDATA: 1 case_32_same_b #case_32_same_b_jump# 1 case_32_same_b #case_32_same_b_join# 0 5000

.globl case_32_same_ae
.type case_32_same_ae,@function
case_32_same_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_ae_branch: jae case_32_same_ae_taken
case_32_same_ae_fall:   movl %edx, %eax
case_32_same_ae_jump:   jmp case_32_same_ae_join
case_32_same_ae_taken:  movl %edx, %eax
case_32_same_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_ae, .-case_32_same_ae
# FDATA: 0 [unknown] 0 1 case_32_same_ae 0 0 10000
# FDATA: 1 case_32_same_ae #case_32_same_ae_branch# 1 case_32_same_ae #case_32_same_ae_taken# 2400 5000
# FDATA: 1 case_32_same_ae #case_32_same_ae_branch# 1 case_32_same_ae #case_32_same_ae_fall# 0 5000
# FDATA: 1 case_32_same_ae #case_32_same_ae_jump# 1 case_32_same_ae #case_32_same_ae_join# 0 5000

.globl case_32_same_e
.type case_32_same_e,@function
case_32_same_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_e_branch: je case_32_same_e_taken
case_32_same_e_fall:   movl %edx, %eax
case_32_same_e_jump:   jmp case_32_same_e_join
case_32_same_e_taken:  movl %edx, %eax
case_32_same_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_e, .-case_32_same_e
# FDATA: 0 [unknown] 0 1 case_32_same_e 0 0 10000
# FDATA: 1 case_32_same_e #case_32_same_e_branch# 1 case_32_same_e #case_32_same_e_taken# 2400 5000
# FDATA: 1 case_32_same_e #case_32_same_e_branch# 1 case_32_same_e #case_32_same_e_fall# 0 5000
# FDATA: 1 case_32_same_e #case_32_same_e_jump# 1 case_32_same_e #case_32_same_e_join# 0 5000

.globl case_32_same_ne
.type case_32_same_ne,@function
case_32_same_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_ne_branch: jne case_32_same_ne_taken
case_32_same_ne_fall:   movl %edx, %eax
case_32_same_ne_jump:   jmp case_32_same_ne_join
case_32_same_ne_taken:  movl %edx, %eax
case_32_same_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_ne, .-case_32_same_ne
# FDATA: 0 [unknown] 0 1 case_32_same_ne 0 0 10000
# FDATA: 1 case_32_same_ne #case_32_same_ne_branch# 1 case_32_same_ne #case_32_same_ne_taken# 2400 5000
# FDATA: 1 case_32_same_ne #case_32_same_ne_branch# 1 case_32_same_ne #case_32_same_ne_fall# 0 5000
# FDATA: 1 case_32_same_ne #case_32_same_ne_jump# 1 case_32_same_ne #case_32_same_ne_join# 0 5000

.globl case_32_same_be
.type case_32_same_be,@function
case_32_same_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_be_branch: jbe case_32_same_be_taken
case_32_same_be_fall:   movl %edx, %eax
case_32_same_be_jump:   jmp case_32_same_be_join
case_32_same_be_taken:  movl %edx, %eax
case_32_same_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_be, .-case_32_same_be
# FDATA: 0 [unknown] 0 1 case_32_same_be 0 0 10000
# FDATA: 1 case_32_same_be #case_32_same_be_branch# 1 case_32_same_be #case_32_same_be_taken# 2400 5000
# FDATA: 1 case_32_same_be #case_32_same_be_branch# 1 case_32_same_be #case_32_same_be_fall# 0 5000
# FDATA: 1 case_32_same_be #case_32_same_be_jump# 1 case_32_same_be #case_32_same_be_join# 0 5000

.globl case_32_same_a
.type case_32_same_a,@function
case_32_same_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_a_branch: ja case_32_same_a_taken
case_32_same_a_fall:   movl %edx, %eax
case_32_same_a_jump:   jmp case_32_same_a_join
case_32_same_a_taken:  movl %edx, %eax
case_32_same_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_a, .-case_32_same_a
# FDATA: 0 [unknown] 0 1 case_32_same_a 0 0 10000
# FDATA: 1 case_32_same_a #case_32_same_a_branch# 1 case_32_same_a #case_32_same_a_taken# 2400 5000
# FDATA: 1 case_32_same_a #case_32_same_a_branch# 1 case_32_same_a #case_32_same_a_fall# 0 5000
# FDATA: 1 case_32_same_a #case_32_same_a_jump# 1 case_32_same_a #case_32_same_a_join# 0 5000

.globl case_32_same_s
.type case_32_same_s,@function
case_32_same_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_s_branch: js case_32_same_s_taken
case_32_same_s_fall:   movl %edx, %eax
case_32_same_s_jump:   jmp case_32_same_s_join
case_32_same_s_taken:  movl %edx, %eax
case_32_same_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_s, .-case_32_same_s
# FDATA: 0 [unknown] 0 1 case_32_same_s 0 0 10000
# FDATA: 1 case_32_same_s #case_32_same_s_branch# 1 case_32_same_s #case_32_same_s_taken# 2400 5000
# FDATA: 1 case_32_same_s #case_32_same_s_branch# 1 case_32_same_s #case_32_same_s_fall# 0 5000
# FDATA: 1 case_32_same_s #case_32_same_s_jump# 1 case_32_same_s #case_32_same_s_join# 0 5000

.globl case_32_same_ns
.type case_32_same_ns,@function
case_32_same_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_ns_branch: jns case_32_same_ns_taken
case_32_same_ns_fall:   movl %edx, %eax
case_32_same_ns_jump:   jmp case_32_same_ns_join
case_32_same_ns_taken:  movl %edx, %eax
case_32_same_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_ns, .-case_32_same_ns
# FDATA: 0 [unknown] 0 1 case_32_same_ns 0 0 10000
# FDATA: 1 case_32_same_ns #case_32_same_ns_branch# 1 case_32_same_ns #case_32_same_ns_taken# 2400 5000
# FDATA: 1 case_32_same_ns #case_32_same_ns_branch# 1 case_32_same_ns #case_32_same_ns_fall# 0 5000
# FDATA: 1 case_32_same_ns #case_32_same_ns_jump# 1 case_32_same_ns #case_32_same_ns_join# 0 5000

.globl case_32_same_p
.type case_32_same_p,@function
case_32_same_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_p_branch: jp case_32_same_p_taken
case_32_same_p_fall:   movl %edx, %eax
case_32_same_p_jump:   jmp case_32_same_p_join
case_32_same_p_taken:  movl %edx, %eax
case_32_same_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_p, .-case_32_same_p
# FDATA: 0 [unknown] 0 1 case_32_same_p 0 0 10000
# FDATA: 1 case_32_same_p #case_32_same_p_branch# 1 case_32_same_p #case_32_same_p_taken# 2400 5000
# FDATA: 1 case_32_same_p #case_32_same_p_branch# 1 case_32_same_p #case_32_same_p_fall# 0 5000
# FDATA: 1 case_32_same_p #case_32_same_p_jump# 1 case_32_same_p #case_32_same_p_join# 0 5000

.globl case_32_same_np
.type case_32_same_np,@function
case_32_same_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_np_branch: jnp case_32_same_np_taken
case_32_same_np_fall:   movl %edx, %eax
case_32_same_np_jump:   jmp case_32_same_np_join
case_32_same_np_taken:  movl %edx, %eax
case_32_same_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_np, .-case_32_same_np
# FDATA: 0 [unknown] 0 1 case_32_same_np 0 0 10000
# FDATA: 1 case_32_same_np #case_32_same_np_branch# 1 case_32_same_np #case_32_same_np_taken# 2400 5000
# FDATA: 1 case_32_same_np #case_32_same_np_branch# 1 case_32_same_np #case_32_same_np_fall# 0 5000
# FDATA: 1 case_32_same_np #case_32_same_np_jump# 1 case_32_same_np #case_32_same_np_join# 0 5000

.globl case_32_same_l
.type case_32_same_l,@function
case_32_same_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_l_branch: jl case_32_same_l_taken
case_32_same_l_fall:   movl %edx, %eax
case_32_same_l_jump:   jmp case_32_same_l_join
case_32_same_l_taken:  movl %edx, %eax
case_32_same_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_l, .-case_32_same_l
# FDATA: 0 [unknown] 0 1 case_32_same_l 0 0 10000
# FDATA: 1 case_32_same_l #case_32_same_l_branch# 1 case_32_same_l #case_32_same_l_taken# 2400 5000
# FDATA: 1 case_32_same_l #case_32_same_l_branch# 1 case_32_same_l #case_32_same_l_fall# 0 5000
# FDATA: 1 case_32_same_l #case_32_same_l_jump# 1 case_32_same_l #case_32_same_l_join# 0 5000

.globl case_32_same_ge
.type case_32_same_ge,@function
case_32_same_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_ge_branch: jge case_32_same_ge_taken
case_32_same_ge_fall:   movl %edx, %eax
case_32_same_ge_jump:   jmp case_32_same_ge_join
case_32_same_ge_taken:  movl %edx, %eax
case_32_same_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_ge, .-case_32_same_ge
# FDATA: 0 [unknown] 0 1 case_32_same_ge 0 0 10000
# FDATA: 1 case_32_same_ge #case_32_same_ge_branch# 1 case_32_same_ge #case_32_same_ge_taken# 2400 5000
# FDATA: 1 case_32_same_ge #case_32_same_ge_branch# 1 case_32_same_ge #case_32_same_ge_fall# 0 5000
# FDATA: 1 case_32_same_ge #case_32_same_ge_jump# 1 case_32_same_ge #case_32_same_ge_join# 0 5000

.globl case_32_same_le
.type case_32_same_le,@function
case_32_same_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_le_branch: jle case_32_same_le_taken
case_32_same_le_fall:   movl %edx, %eax
case_32_same_le_jump:   jmp case_32_same_le_join
case_32_same_le_taken:  movl %edx, %eax
case_32_same_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_le, .-case_32_same_le
# FDATA: 0 [unknown] 0 1 case_32_same_le 0 0 10000
# FDATA: 1 case_32_same_le #case_32_same_le_branch# 1 case_32_same_le #case_32_same_le_taken# 2400 5000
# FDATA: 1 case_32_same_le #case_32_same_le_branch# 1 case_32_same_le #case_32_same_le_fall# 0 5000
# FDATA: 1 case_32_same_le #case_32_same_le_jump# 1 case_32_same_le #case_32_same_le_join# 0 5000

.globl case_32_same_g
.type case_32_same_g,@function
case_32_same_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_same_g_branch: jg case_32_same_g_taken
case_32_same_g_fall:   movl %edx, %eax
case_32_same_g_jump:   jmp case_32_same_g_join
case_32_same_g_taken:  movl %edx, %eax
case_32_same_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_same_g, .-case_32_same_g
# FDATA: 0 [unknown] 0 1 case_32_same_g 0 0 10000
# FDATA: 1 case_32_same_g #case_32_same_g_branch# 1 case_32_same_g #case_32_same_g_taken# 2400 5000
# FDATA: 1 case_32_same_g #case_32_same_g_branch# 1 case_32_same_g #case_32_same_g_fall# 0 5000
# FDATA: 1 case_32_same_g #case_32_same_g_jump# 1 case_32_same_g #case_32_same_g_join# 0 5000

.globl case_32_both_self_o
.type case_32_both_self_o,@function
case_32_both_self_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_o_branch: jo case_32_both_self_o_taken
case_32_both_self_o_fall:   movl %eax, %eax
case_32_both_self_o_jump:   jmp case_32_both_self_o_join
case_32_both_self_o_taken:  movl %eax, %eax
case_32_both_self_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_o, .-case_32_both_self_o
# FDATA: 0 [unknown] 0 1 case_32_both_self_o 0 0 10000
# FDATA: 1 case_32_both_self_o #case_32_both_self_o_branch# 1 case_32_both_self_o #case_32_both_self_o_taken# 2400 5000
# FDATA: 1 case_32_both_self_o #case_32_both_self_o_branch# 1 case_32_both_self_o #case_32_both_self_o_fall# 0 5000
# FDATA: 1 case_32_both_self_o #case_32_both_self_o_jump# 1 case_32_both_self_o #case_32_both_self_o_join# 0 5000

.globl case_32_both_self_no
.type case_32_both_self_no,@function
case_32_both_self_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_no_branch: jno case_32_both_self_no_taken
case_32_both_self_no_fall:   movl %eax, %eax
case_32_both_self_no_jump:   jmp case_32_both_self_no_join
case_32_both_self_no_taken:  movl %eax, %eax
case_32_both_self_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_no, .-case_32_both_self_no
# FDATA: 0 [unknown] 0 1 case_32_both_self_no 0 0 10000
# FDATA: 1 case_32_both_self_no #case_32_both_self_no_branch# 1 case_32_both_self_no #case_32_both_self_no_taken# 2400 5000
# FDATA: 1 case_32_both_self_no #case_32_both_self_no_branch# 1 case_32_both_self_no #case_32_both_self_no_fall# 0 5000
# FDATA: 1 case_32_both_self_no #case_32_both_self_no_jump# 1 case_32_both_self_no #case_32_both_self_no_join# 0 5000

.globl case_32_both_self_b
.type case_32_both_self_b,@function
case_32_both_self_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_b_branch: jb case_32_both_self_b_taken
case_32_both_self_b_fall:   movl %eax, %eax
case_32_both_self_b_jump:   jmp case_32_both_self_b_join
case_32_both_self_b_taken:  movl %eax, %eax
case_32_both_self_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_b, .-case_32_both_self_b
# FDATA: 0 [unknown] 0 1 case_32_both_self_b 0 0 10000
# FDATA: 1 case_32_both_self_b #case_32_both_self_b_branch# 1 case_32_both_self_b #case_32_both_self_b_taken# 2400 5000
# FDATA: 1 case_32_both_self_b #case_32_both_self_b_branch# 1 case_32_both_self_b #case_32_both_self_b_fall# 0 5000
# FDATA: 1 case_32_both_self_b #case_32_both_self_b_jump# 1 case_32_both_self_b #case_32_both_self_b_join# 0 5000

.globl case_32_both_self_ae
.type case_32_both_self_ae,@function
case_32_both_self_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_ae_branch: jae case_32_both_self_ae_taken
case_32_both_self_ae_fall:   movl %eax, %eax
case_32_both_self_ae_jump:   jmp case_32_both_self_ae_join
case_32_both_self_ae_taken:  movl %eax, %eax
case_32_both_self_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_ae, .-case_32_both_self_ae
# FDATA: 0 [unknown] 0 1 case_32_both_self_ae 0 0 10000
# FDATA: 1 case_32_both_self_ae #case_32_both_self_ae_branch# 1 case_32_both_self_ae #case_32_both_self_ae_taken# 2400 5000
# FDATA: 1 case_32_both_self_ae #case_32_both_self_ae_branch# 1 case_32_both_self_ae #case_32_both_self_ae_fall# 0 5000
# FDATA: 1 case_32_both_self_ae #case_32_both_self_ae_jump# 1 case_32_both_self_ae #case_32_both_self_ae_join# 0 5000

.globl case_32_both_self_e
.type case_32_both_self_e,@function
case_32_both_self_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_e_branch: je case_32_both_self_e_taken
case_32_both_self_e_fall:   movl %eax, %eax
case_32_both_self_e_jump:   jmp case_32_both_self_e_join
case_32_both_self_e_taken:  movl %eax, %eax
case_32_both_self_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_e, .-case_32_both_self_e
# FDATA: 0 [unknown] 0 1 case_32_both_self_e 0 0 10000
# FDATA: 1 case_32_both_self_e #case_32_both_self_e_branch# 1 case_32_both_self_e #case_32_both_self_e_taken# 2400 5000
# FDATA: 1 case_32_both_self_e #case_32_both_self_e_branch# 1 case_32_both_self_e #case_32_both_self_e_fall# 0 5000
# FDATA: 1 case_32_both_self_e #case_32_both_self_e_jump# 1 case_32_both_self_e #case_32_both_self_e_join# 0 5000

.globl case_32_both_self_ne
.type case_32_both_self_ne,@function
case_32_both_self_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_ne_branch: jne case_32_both_self_ne_taken
case_32_both_self_ne_fall:   movl %eax, %eax
case_32_both_self_ne_jump:   jmp case_32_both_self_ne_join
case_32_both_self_ne_taken:  movl %eax, %eax
case_32_both_self_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_ne, .-case_32_both_self_ne
# FDATA: 0 [unknown] 0 1 case_32_both_self_ne 0 0 10000
# FDATA: 1 case_32_both_self_ne #case_32_both_self_ne_branch# 1 case_32_both_self_ne #case_32_both_self_ne_taken# 2400 5000
# FDATA: 1 case_32_both_self_ne #case_32_both_self_ne_branch# 1 case_32_both_self_ne #case_32_both_self_ne_fall# 0 5000
# FDATA: 1 case_32_both_self_ne #case_32_both_self_ne_jump# 1 case_32_both_self_ne #case_32_both_self_ne_join# 0 5000

.globl case_32_both_self_be
.type case_32_both_self_be,@function
case_32_both_self_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_be_branch: jbe case_32_both_self_be_taken
case_32_both_self_be_fall:   movl %eax, %eax
case_32_both_self_be_jump:   jmp case_32_both_self_be_join
case_32_both_self_be_taken:  movl %eax, %eax
case_32_both_self_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_be, .-case_32_both_self_be
# FDATA: 0 [unknown] 0 1 case_32_both_self_be 0 0 10000
# FDATA: 1 case_32_both_self_be #case_32_both_self_be_branch# 1 case_32_both_self_be #case_32_both_self_be_taken# 2400 5000
# FDATA: 1 case_32_both_self_be #case_32_both_self_be_branch# 1 case_32_both_self_be #case_32_both_self_be_fall# 0 5000
# FDATA: 1 case_32_both_self_be #case_32_both_self_be_jump# 1 case_32_both_self_be #case_32_both_self_be_join# 0 5000

.globl case_32_both_self_a
.type case_32_both_self_a,@function
case_32_both_self_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_a_branch: ja case_32_both_self_a_taken
case_32_both_self_a_fall:   movl %eax, %eax
case_32_both_self_a_jump:   jmp case_32_both_self_a_join
case_32_both_self_a_taken:  movl %eax, %eax
case_32_both_self_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_a, .-case_32_both_self_a
# FDATA: 0 [unknown] 0 1 case_32_both_self_a 0 0 10000
# FDATA: 1 case_32_both_self_a #case_32_both_self_a_branch# 1 case_32_both_self_a #case_32_both_self_a_taken# 2400 5000
# FDATA: 1 case_32_both_self_a #case_32_both_self_a_branch# 1 case_32_both_self_a #case_32_both_self_a_fall# 0 5000
# FDATA: 1 case_32_both_self_a #case_32_both_self_a_jump# 1 case_32_both_self_a #case_32_both_self_a_join# 0 5000

.globl case_32_both_self_s
.type case_32_both_self_s,@function
case_32_both_self_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_s_branch: js case_32_both_self_s_taken
case_32_both_self_s_fall:   movl %eax, %eax
case_32_both_self_s_jump:   jmp case_32_both_self_s_join
case_32_both_self_s_taken:  movl %eax, %eax
case_32_both_self_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_s, .-case_32_both_self_s
# FDATA: 0 [unknown] 0 1 case_32_both_self_s 0 0 10000
# FDATA: 1 case_32_both_self_s #case_32_both_self_s_branch# 1 case_32_both_self_s #case_32_both_self_s_taken# 2400 5000
# FDATA: 1 case_32_both_self_s #case_32_both_self_s_branch# 1 case_32_both_self_s #case_32_both_self_s_fall# 0 5000
# FDATA: 1 case_32_both_self_s #case_32_both_self_s_jump# 1 case_32_both_self_s #case_32_both_self_s_join# 0 5000

.globl case_32_both_self_ns
.type case_32_both_self_ns,@function
case_32_both_self_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_ns_branch: jns case_32_both_self_ns_taken
case_32_both_self_ns_fall:   movl %eax, %eax
case_32_both_self_ns_jump:   jmp case_32_both_self_ns_join
case_32_both_self_ns_taken:  movl %eax, %eax
case_32_both_self_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_ns, .-case_32_both_self_ns
# FDATA: 0 [unknown] 0 1 case_32_both_self_ns 0 0 10000
# FDATA: 1 case_32_both_self_ns #case_32_both_self_ns_branch# 1 case_32_both_self_ns #case_32_both_self_ns_taken# 2400 5000
# FDATA: 1 case_32_both_self_ns #case_32_both_self_ns_branch# 1 case_32_both_self_ns #case_32_both_self_ns_fall# 0 5000
# FDATA: 1 case_32_both_self_ns #case_32_both_self_ns_jump# 1 case_32_both_self_ns #case_32_both_self_ns_join# 0 5000

.globl case_32_both_self_p
.type case_32_both_self_p,@function
case_32_both_self_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_p_branch: jp case_32_both_self_p_taken
case_32_both_self_p_fall:   movl %eax, %eax
case_32_both_self_p_jump:   jmp case_32_both_self_p_join
case_32_both_self_p_taken:  movl %eax, %eax
case_32_both_self_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_p, .-case_32_both_self_p
# FDATA: 0 [unknown] 0 1 case_32_both_self_p 0 0 10000
# FDATA: 1 case_32_both_self_p #case_32_both_self_p_branch# 1 case_32_both_self_p #case_32_both_self_p_taken# 2400 5000
# FDATA: 1 case_32_both_self_p #case_32_both_self_p_branch# 1 case_32_both_self_p #case_32_both_self_p_fall# 0 5000
# FDATA: 1 case_32_both_self_p #case_32_both_self_p_jump# 1 case_32_both_self_p #case_32_both_self_p_join# 0 5000

.globl case_32_both_self_np
.type case_32_both_self_np,@function
case_32_both_self_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_np_branch: jnp case_32_both_self_np_taken
case_32_both_self_np_fall:   movl %eax, %eax
case_32_both_self_np_jump:   jmp case_32_both_self_np_join
case_32_both_self_np_taken:  movl %eax, %eax
case_32_both_self_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_np, .-case_32_both_self_np
# FDATA: 0 [unknown] 0 1 case_32_both_self_np 0 0 10000
# FDATA: 1 case_32_both_self_np #case_32_both_self_np_branch# 1 case_32_both_self_np #case_32_both_self_np_taken# 2400 5000
# FDATA: 1 case_32_both_self_np #case_32_both_self_np_branch# 1 case_32_both_self_np #case_32_both_self_np_fall# 0 5000
# FDATA: 1 case_32_both_self_np #case_32_both_self_np_jump# 1 case_32_both_self_np #case_32_both_self_np_join# 0 5000

.globl case_32_both_self_l
.type case_32_both_self_l,@function
case_32_both_self_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_l_branch: jl case_32_both_self_l_taken
case_32_both_self_l_fall:   movl %eax, %eax
case_32_both_self_l_jump:   jmp case_32_both_self_l_join
case_32_both_self_l_taken:  movl %eax, %eax
case_32_both_self_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_l, .-case_32_both_self_l
# FDATA: 0 [unknown] 0 1 case_32_both_self_l 0 0 10000
# FDATA: 1 case_32_both_self_l #case_32_both_self_l_branch# 1 case_32_both_self_l #case_32_both_self_l_taken# 2400 5000
# FDATA: 1 case_32_both_self_l #case_32_both_self_l_branch# 1 case_32_both_self_l #case_32_both_self_l_fall# 0 5000
# FDATA: 1 case_32_both_self_l #case_32_both_self_l_jump# 1 case_32_both_self_l #case_32_both_self_l_join# 0 5000

.globl case_32_both_self_ge
.type case_32_both_self_ge,@function
case_32_both_self_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_ge_branch: jge case_32_both_self_ge_taken
case_32_both_self_ge_fall:   movl %eax, %eax
case_32_both_self_ge_jump:   jmp case_32_both_self_ge_join
case_32_both_self_ge_taken:  movl %eax, %eax
case_32_both_self_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_ge, .-case_32_both_self_ge
# FDATA: 0 [unknown] 0 1 case_32_both_self_ge 0 0 10000
# FDATA: 1 case_32_both_self_ge #case_32_both_self_ge_branch# 1 case_32_both_self_ge #case_32_both_self_ge_taken# 2400 5000
# FDATA: 1 case_32_both_self_ge #case_32_both_self_ge_branch# 1 case_32_both_self_ge #case_32_both_self_ge_fall# 0 5000
# FDATA: 1 case_32_both_self_ge #case_32_both_self_ge_jump# 1 case_32_both_self_ge #case_32_both_self_ge_join# 0 5000

.globl case_32_both_self_le
.type case_32_both_self_le,@function
case_32_both_self_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_le_branch: jle case_32_both_self_le_taken
case_32_both_self_le_fall:   movl %eax, %eax
case_32_both_self_le_jump:   jmp case_32_both_self_le_join
case_32_both_self_le_taken:  movl %eax, %eax
case_32_both_self_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_le, .-case_32_both_self_le
# FDATA: 0 [unknown] 0 1 case_32_both_self_le 0 0 10000
# FDATA: 1 case_32_both_self_le #case_32_both_self_le_branch# 1 case_32_both_self_le #case_32_both_self_le_taken# 2400 5000
# FDATA: 1 case_32_both_self_le #case_32_both_self_le_branch# 1 case_32_both_self_le #case_32_both_self_le_fall# 0 5000
# FDATA: 1 case_32_both_self_le #case_32_both_self_le_jump# 1 case_32_both_self_le #case_32_both_self_le_join# 0 5000

.globl case_32_both_self_g
.type case_32_both_self_g,@function
case_32_both_self_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_32_both_self_g_branch: jg case_32_both_self_g_taken
case_32_both_self_g_fall:   movl %eax, %eax
case_32_both_self_g_jump:   jmp case_32_both_self_g_join
case_32_both_self_g_taken:  movl %eax, %eax
case_32_both_self_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_32_both_self_g, .-case_32_both_self_g
# FDATA: 0 [unknown] 0 1 case_32_both_self_g 0 0 10000
# FDATA: 1 case_32_both_self_g #case_32_both_self_g_branch# 1 case_32_both_self_g #case_32_both_self_g_taken# 2400 5000
# FDATA: 1 case_32_both_self_g #case_32_both_self_g_branch# 1 case_32_both_self_g #case_32_both_self_g_fall# 0 5000
# FDATA: 1 case_32_both_self_g #case_32_both_self_g_jump# 1 case_32_both_self_g #case_32_both_self_g_join# 0 5000

.globl case_64_distinct_o
.type case_64_distinct_o,@function
case_64_distinct_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_o_branch: jo case_64_distinct_o_taken
case_64_distinct_o_fall:   movq %rcx, %rax
case_64_distinct_o_jump:   jmp case_64_distinct_o_join
case_64_distinct_o_taken:  movq %rdx, %rax
case_64_distinct_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_o, .-case_64_distinct_o
# FDATA: 0 [unknown] 0 1 case_64_distinct_o 0 0 10000
# FDATA: 1 case_64_distinct_o #case_64_distinct_o_branch# 1 case_64_distinct_o #case_64_distinct_o_taken# 2400 5000
# FDATA: 1 case_64_distinct_o #case_64_distinct_o_branch# 1 case_64_distinct_o #case_64_distinct_o_fall# 0 5000
# FDATA: 1 case_64_distinct_o #case_64_distinct_o_jump# 1 case_64_distinct_o #case_64_distinct_o_join# 0 5000

.globl case_64_distinct_no
.type case_64_distinct_no,@function
case_64_distinct_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_no_branch: jno case_64_distinct_no_taken
case_64_distinct_no_fall:   movq %rcx, %rax
case_64_distinct_no_jump:   jmp case_64_distinct_no_join
case_64_distinct_no_taken:  movq %rdx, %rax
case_64_distinct_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_no, .-case_64_distinct_no
# FDATA: 0 [unknown] 0 1 case_64_distinct_no 0 0 10000
# FDATA: 1 case_64_distinct_no #case_64_distinct_no_branch# 1 case_64_distinct_no #case_64_distinct_no_taken# 2400 5000
# FDATA: 1 case_64_distinct_no #case_64_distinct_no_branch# 1 case_64_distinct_no #case_64_distinct_no_fall# 0 5000
# FDATA: 1 case_64_distinct_no #case_64_distinct_no_jump# 1 case_64_distinct_no #case_64_distinct_no_join# 0 5000

.globl case_64_distinct_b
.type case_64_distinct_b,@function
case_64_distinct_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_b_branch: jb case_64_distinct_b_taken
case_64_distinct_b_fall:   movq %rcx, %rax
case_64_distinct_b_jump:   jmp case_64_distinct_b_join
case_64_distinct_b_taken:  movq %rdx, %rax
case_64_distinct_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_b, .-case_64_distinct_b
# FDATA: 0 [unknown] 0 1 case_64_distinct_b 0 0 10000
# FDATA: 1 case_64_distinct_b #case_64_distinct_b_branch# 1 case_64_distinct_b #case_64_distinct_b_taken# 2400 5000
# FDATA: 1 case_64_distinct_b #case_64_distinct_b_branch# 1 case_64_distinct_b #case_64_distinct_b_fall# 0 5000
# FDATA: 1 case_64_distinct_b #case_64_distinct_b_jump# 1 case_64_distinct_b #case_64_distinct_b_join# 0 5000

.globl case_64_distinct_ae
.type case_64_distinct_ae,@function
case_64_distinct_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_ae_branch: jae case_64_distinct_ae_taken
case_64_distinct_ae_fall:   movq %rcx, %rax
case_64_distinct_ae_jump:   jmp case_64_distinct_ae_join
case_64_distinct_ae_taken:  movq %rdx, %rax
case_64_distinct_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_ae, .-case_64_distinct_ae
# FDATA: 0 [unknown] 0 1 case_64_distinct_ae 0 0 10000
# FDATA: 1 case_64_distinct_ae #case_64_distinct_ae_branch# 1 case_64_distinct_ae #case_64_distinct_ae_taken# 2400 5000
# FDATA: 1 case_64_distinct_ae #case_64_distinct_ae_branch# 1 case_64_distinct_ae #case_64_distinct_ae_fall# 0 5000
# FDATA: 1 case_64_distinct_ae #case_64_distinct_ae_jump# 1 case_64_distinct_ae #case_64_distinct_ae_join# 0 5000

.globl case_64_distinct_e
.type case_64_distinct_e,@function
case_64_distinct_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_e_branch: je case_64_distinct_e_taken
case_64_distinct_e_fall:   movq %rcx, %rax
case_64_distinct_e_jump:   jmp case_64_distinct_e_join
case_64_distinct_e_taken:  movq %rdx, %rax
case_64_distinct_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_e, .-case_64_distinct_e
# FDATA: 0 [unknown] 0 1 case_64_distinct_e 0 0 10000
# FDATA: 1 case_64_distinct_e #case_64_distinct_e_branch# 1 case_64_distinct_e #case_64_distinct_e_taken# 2400 5000
# FDATA: 1 case_64_distinct_e #case_64_distinct_e_branch# 1 case_64_distinct_e #case_64_distinct_e_fall# 0 5000
# FDATA: 1 case_64_distinct_e #case_64_distinct_e_jump# 1 case_64_distinct_e #case_64_distinct_e_join# 0 5000

.globl case_64_distinct_ne
.type case_64_distinct_ne,@function
case_64_distinct_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_ne_branch: jne case_64_distinct_ne_taken
case_64_distinct_ne_fall:   movq %rcx, %rax
case_64_distinct_ne_jump:   jmp case_64_distinct_ne_join
case_64_distinct_ne_taken:  movq %rdx, %rax
case_64_distinct_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_ne, .-case_64_distinct_ne
# FDATA: 0 [unknown] 0 1 case_64_distinct_ne 0 0 10000
# FDATA: 1 case_64_distinct_ne #case_64_distinct_ne_branch# 1 case_64_distinct_ne #case_64_distinct_ne_taken# 2400 5000
# FDATA: 1 case_64_distinct_ne #case_64_distinct_ne_branch# 1 case_64_distinct_ne #case_64_distinct_ne_fall# 0 5000
# FDATA: 1 case_64_distinct_ne #case_64_distinct_ne_jump# 1 case_64_distinct_ne #case_64_distinct_ne_join# 0 5000

.globl case_64_distinct_be
.type case_64_distinct_be,@function
case_64_distinct_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_be_branch: jbe case_64_distinct_be_taken
case_64_distinct_be_fall:   movq %rcx, %rax
case_64_distinct_be_jump:   jmp case_64_distinct_be_join
case_64_distinct_be_taken:  movq %rdx, %rax
case_64_distinct_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_be, .-case_64_distinct_be
# FDATA: 0 [unknown] 0 1 case_64_distinct_be 0 0 10000
# FDATA: 1 case_64_distinct_be #case_64_distinct_be_branch# 1 case_64_distinct_be #case_64_distinct_be_taken# 2400 5000
# FDATA: 1 case_64_distinct_be #case_64_distinct_be_branch# 1 case_64_distinct_be #case_64_distinct_be_fall# 0 5000
# FDATA: 1 case_64_distinct_be #case_64_distinct_be_jump# 1 case_64_distinct_be #case_64_distinct_be_join# 0 5000

.globl case_64_distinct_a
.type case_64_distinct_a,@function
case_64_distinct_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_a_branch: ja case_64_distinct_a_taken
case_64_distinct_a_fall:   movq %rcx, %rax
case_64_distinct_a_jump:   jmp case_64_distinct_a_join
case_64_distinct_a_taken:  movq %rdx, %rax
case_64_distinct_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_a, .-case_64_distinct_a
# FDATA: 0 [unknown] 0 1 case_64_distinct_a 0 0 10000
# FDATA: 1 case_64_distinct_a #case_64_distinct_a_branch# 1 case_64_distinct_a #case_64_distinct_a_taken# 2400 5000
# FDATA: 1 case_64_distinct_a #case_64_distinct_a_branch# 1 case_64_distinct_a #case_64_distinct_a_fall# 0 5000
# FDATA: 1 case_64_distinct_a #case_64_distinct_a_jump# 1 case_64_distinct_a #case_64_distinct_a_join# 0 5000

.globl case_64_distinct_s
.type case_64_distinct_s,@function
case_64_distinct_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_s_branch: js case_64_distinct_s_taken
case_64_distinct_s_fall:   movq %rcx, %rax
case_64_distinct_s_jump:   jmp case_64_distinct_s_join
case_64_distinct_s_taken:  movq %rdx, %rax
case_64_distinct_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_s, .-case_64_distinct_s
# FDATA: 0 [unknown] 0 1 case_64_distinct_s 0 0 10000
# FDATA: 1 case_64_distinct_s #case_64_distinct_s_branch# 1 case_64_distinct_s #case_64_distinct_s_taken# 2400 5000
# FDATA: 1 case_64_distinct_s #case_64_distinct_s_branch# 1 case_64_distinct_s #case_64_distinct_s_fall# 0 5000
# FDATA: 1 case_64_distinct_s #case_64_distinct_s_jump# 1 case_64_distinct_s #case_64_distinct_s_join# 0 5000

.globl case_64_distinct_ns
.type case_64_distinct_ns,@function
case_64_distinct_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_ns_branch: jns case_64_distinct_ns_taken
case_64_distinct_ns_fall:   movq %rcx, %rax
case_64_distinct_ns_jump:   jmp case_64_distinct_ns_join
case_64_distinct_ns_taken:  movq %rdx, %rax
case_64_distinct_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_ns, .-case_64_distinct_ns
# FDATA: 0 [unknown] 0 1 case_64_distinct_ns 0 0 10000
# FDATA: 1 case_64_distinct_ns #case_64_distinct_ns_branch# 1 case_64_distinct_ns #case_64_distinct_ns_taken# 2400 5000
# FDATA: 1 case_64_distinct_ns #case_64_distinct_ns_branch# 1 case_64_distinct_ns #case_64_distinct_ns_fall# 0 5000
# FDATA: 1 case_64_distinct_ns #case_64_distinct_ns_jump# 1 case_64_distinct_ns #case_64_distinct_ns_join# 0 5000

.globl case_64_distinct_p
.type case_64_distinct_p,@function
case_64_distinct_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_p_branch: jp case_64_distinct_p_taken
case_64_distinct_p_fall:   movq %rcx, %rax
case_64_distinct_p_jump:   jmp case_64_distinct_p_join
case_64_distinct_p_taken:  movq %rdx, %rax
case_64_distinct_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_p, .-case_64_distinct_p
# FDATA: 0 [unknown] 0 1 case_64_distinct_p 0 0 10000
# FDATA: 1 case_64_distinct_p #case_64_distinct_p_branch# 1 case_64_distinct_p #case_64_distinct_p_taken# 2400 5000
# FDATA: 1 case_64_distinct_p #case_64_distinct_p_branch# 1 case_64_distinct_p #case_64_distinct_p_fall# 0 5000
# FDATA: 1 case_64_distinct_p #case_64_distinct_p_jump# 1 case_64_distinct_p #case_64_distinct_p_join# 0 5000

.globl case_64_distinct_np
.type case_64_distinct_np,@function
case_64_distinct_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_np_branch: jnp case_64_distinct_np_taken
case_64_distinct_np_fall:   movq %rcx, %rax
case_64_distinct_np_jump:   jmp case_64_distinct_np_join
case_64_distinct_np_taken:  movq %rdx, %rax
case_64_distinct_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_np, .-case_64_distinct_np
# FDATA: 0 [unknown] 0 1 case_64_distinct_np 0 0 10000
# FDATA: 1 case_64_distinct_np #case_64_distinct_np_branch# 1 case_64_distinct_np #case_64_distinct_np_taken# 2400 5000
# FDATA: 1 case_64_distinct_np #case_64_distinct_np_branch# 1 case_64_distinct_np #case_64_distinct_np_fall# 0 5000
# FDATA: 1 case_64_distinct_np #case_64_distinct_np_jump# 1 case_64_distinct_np #case_64_distinct_np_join# 0 5000

.globl case_64_distinct_l
.type case_64_distinct_l,@function
case_64_distinct_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_l_branch: jl case_64_distinct_l_taken
case_64_distinct_l_fall:   movq %rcx, %rax
case_64_distinct_l_jump:   jmp case_64_distinct_l_join
case_64_distinct_l_taken:  movq %rdx, %rax
case_64_distinct_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_l, .-case_64_distinct_l
# FDATA: 0 [unknown] 0 1 case_64_distinct_l 0 0 10000
# FDATA: 1 case_64_distinct_l #case_64_distinct_l_branch# 1 case_64_distinct_l #case_64_distinct_l_taken# 2400 5000
# FDATA: 1 case_64_distinct_l #case_64_distinct_l_branch# 1 case_64_distinct_l #case_64_distinct_l_fall# 0 5000
# FDATA: 1 case_64_distinct_l #case_64_distinct_l_jump# 1 case_64_distinct_l #case_64_distinct_l_join# 0 5000

.globl case_64_distinct_ge
.type case_64_distinct_ge,@function
case_64_distinct_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_ge_branch: jge case_64_distinct_ge_taken
case_64_distinct_ge_fall:   movq %rcx, %rax
case_64_distinct_ge_jump:   jmp case_64_distinct_ge_join
case_64_distinct_ge_taken:  movq %rdx, %rax
case_64_distinct_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_ge, .-case_64_distinct_ge
# FDATA: 0 [unknown] 0 1 case_64_distinct_ge 0 0 10000
# FDATA: 1 case_64_distinct_ge #case_64_distinct_ge_branch# 1 case_64_distinct_ge #case_64_distinct_ge_taken# 2400 5000
# FDATA: 1 case_64_distinct_ge #case_64_distinct_ge_branch# 1 case_64_distinct_ge #case_64_distinct_ge_fall# 0 5000
# FDATA: 1 case_64_distinct_ge #case_64_distinct_ge_jump# 1 case_64_distinct_ge #case_64_distinct_ge_join# 0 5000

.globl case_64_distinct_le
.type case_64_distinct_le,@function
case_64_distinct_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_le_branch: jle case_64_distinct_le_taken
case_64_distinct_le_fall:   movq %rcx, %rax
case_64_distinct_le_jump:   jmp case_64_distinct_le_join
case_64_distinct_le_taken:  movq %rdx, %rax
case_64_distinct_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_le, .-case_64_distinct_le
# FDATA: 0 [unknown] 0 1 case_64_distinct_le 0 0 10000
# FDATA: 1 case_64_distinct_le #case_64_distinct_le_branch# 1 case_64_distinct_le #case_64_distinct_le_taken# 2400 5000
# FDATA: 1 case_64_distinct_le #case_64_distinct_le_branch# 1 case_64_distinct_le #case_64_distinct_le_fall# 0 5000
# FDATA: 1 case_64_distinct_le #case_64_distinct_le_jump# 1 case_64_distinct_le #case_64_distinct_le_join# 0 5000

.globl case_64_distinct_g
.type case_64_distinct_g,@function
case_64_distinct_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_distinct_g_branch: jg case_64_distinct_g_taken
case_64_distinct_g_fall:   movq %rcx, %rax
case_64_distinct_g_jump:   jmp case_64_distinct_g_join
case_64_distinct_g_taken:  movq %rdx, %rax
case_64_distinct_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_distinct_g, .-case_64_distinct_g
# FDATA: 0 [unknown] 0 1 case_64_distinct_g 0 0 10000
# FDATA: 1 case_64_distinct_g #case_64_distinct_g_branch# 1 case_64_distinct_g #case_64_distinct_g_taken# 2400 5000
# FDATA: 1 case_64_distinct_g #case_64_distinct_g_branch# 1 case_64_distinct_g #case_64_distinct_g_fall# 0 5000
# FDATA: 1 case_64_distinct_g #case_64_distinct_g_jump# 1 case_64_distinct_g #case_64_distinct_g_join# 0 5000

.globl case_64_taken_self_o
.type case_64_taken_self_o,@function
case_64_taken_self_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_o_branch: jo case_64_taken_self_o_taken
case_64_taken_self_o_fall:   movq %rcx, %rax
case_64_taken_self_o_jump:   jmp case_64_taken_self_o_join
case_64_taken_self_o_taken:  movq %rax, %rax
case_64_taken_self_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_o, .-case_64_taken_self_o
# FDATA: 0 [unknown] 0 1 case_64_taken_self_o 0 0 10000
# FDATA: 1 case_64_taken_self_o #case_64_taken_self_o_branch# 1 case_64_taken_self_o #case_64_taken_self_o_taken# 2400 5000
# FDATA: 1 case_64_taken_self_o #case_64_taken_self_o_branch# 1 case_64_taken_self_o #case_64_taken_self_o_fall# 0 5000
# FDATA: 1 case_64_taken_self_o #case_64_taken_self_o_jump# 1 case_64_taken_self_o #case_64_taken_self_o_join# 0 5000

.globl case_64_taken_self_no
.type case_64_taken_self_no,@function
case_64_taken_self_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_no_branch: jno case_64_taken_self_no_taken
case_64_taken_self_no_fall:   movq %rcx, %rax
case_64_taken_self_no_jump:   jmp case_64_taken_self_no_join
case_64_taken_self_no_taken:  movq %rax, %rax
case_64_taken_self_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_no, .-case_64_taken_self_no
# FDATA: 0 [unknown] 0 1 case_64_taken_self_no 0 0 10000
# FDATA: 1 case_64_taken_self_no #case_64_taken_self_no_branch# 1 case_64_taken_self_no #case_64_taken_self_no_taken# 2400 5000
# FDATA: 1 case_64_taken_self_no #case_64_taken_self_no_branch# 1 case_64_taken_self_no #case_64_taken_self_no_fall# 0 5000
# FDATA: 1 case_64_taken_self_no #case_64_taken_self_no_jump# 1 case_64_taken_self_no #case_64_taken_self_no_join# 0 5000

.globl case_64_taken_self_b
.type case_64_taken_self_b,@function
case_64_taken_self_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_b_branch: jb case_64_taken_self_b_taken
case_64_taken_self_b_fall:   movq %rcx, %rax
case_64_taken_self_b_jump:   jmp case_64_taken_self_b_join
case_64_taken_self_b_taken:  movq %rax, %rax
case_64_taken_self_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_b, .-case_64_taken_self_b
# FDATA: 0 [unknown] 0 1 case_64_taken_self_b 0 0 10000
# FDATA: 1 case_64_taken_self_b #case_64_taken_self_b_branch# 1 case_64_taken_self_b #case_64_taken_self_b_taken# 2400 5000
# FDATA: 1 case_64_taken_self_b #case_64_taken_self_b_branch# 1 case_64_taken_self_b #case_64_taken_self_b_fall# 0 5000
# FDATA: 1 case_64_taken_self_b #case_64_taken_self_b_jump# 1 case_64_taken_self_b #case_64_taken_self_b_join# 0 5000

.globl case_64_taken_self_ae
.type case_64_taken_self_ae,@function
case_64_taken_self_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_ae_branch: jae case_64_taken_self_ae_taken
case_64_taken_self_ae_fall:   movq %rcx, %rax
case_64_taken_self_ae_jump:   jmp case_64_taken_self_ae_join
case_64_taken_self_ae_taken:  movq %rax, %rax
case_64_taken_self_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_ae, .-case_64_taken_self_ae
# FDATA: 0 [unknown] 0 1 case_64_taken_self_ae 0 0 10000
# FDATA: 1 case_64_taken_self_ae #case_64_taken_self_ae_branch# 1 case_64_taken_self_ae #case_64_taken_self_ae_taken# 2400 5000
# FDATA: 1 case_64_taken_self_ae #case_64_taken_self_ae_branch# 1 case_64_taken_self_ae #case_64_taken_self_ae_fall# 0 5000
# FDATA: 1 case_64_taken_self_ae #case_64_taken_self_ae_jump# 1 case_64_taken_self_ae #case_64_taken_self_ae_join# 0 5000

.globl case_64_taken_self_e
.type case_64_taken_self_e,@function
case_64_taken_self_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_e_branch: je case_64_taken_self_e_taken
case_64_taken_self_e_fall:   movq %rcx, %rax
case_64_taken_self_e_jump:   jmp case_64_taken_self_e_join
case_64_taken_self_e_taken:  movq %rax, %rax
case_64_taken_self_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_e, .-case_64_taken_self_e
# FDATA: 0 [unknown] 0 1 case_64_taken_self_e 0 0 10000
# FDATA: 1 case_64_taken_self_e #case_64_taken_self_e_branch# 1 case_64_taken_self_e #case_64_taken_self_e_taken# 2400 5000
# FDATA: 1 case_64_taken_self_e #case_64_taken_self_e_branch# 1 case_64_taken_self_e #case_64_taken_self_e_fall# 0 5000
# FDATA: 1 case_64_taken_self_e #case_64_taken_self_e_jump# 1 case_64_taken_self_e #case_64_taken_self_e_join# 0 5000

.globl case_64_taken_self_ne
.type case_64_taken_self_ne,@function
case_64_taken_self_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_ne_branch: jne case_64_taken_self_ne_taken
case_64_taken_self_ne_fall:   movq %rcx, %rax
case_64_taken_self_ne_jump:   jmp case_64_taken_self_ne_join
case_64_taken_self_ne_taken:  movq %rax, %rax
case_64_taken_self_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_ne, .-case_64_taken_self_ne
# FDATA: 0 [unknown] 0 1 case_64_taken_self_ne 0 0 10000
# FDATA: 1 case_64_taken_self_ne #case_64_taken_self_ne_branch# 1 case_64_taken_self_ne #case_64_taken_self_ne_taken# 2400 5000
# FDATA: 1 case_64_taken_self_ne #case_64_taken_self_ne_branch# 1 case_64_taken_self_ne #case_64_taken_self_ne_fall# 0 5000
# FDATA: 1 case_64_taken_self_ne #case_64_taken_self_ne_jump# 1 case_64_taken_self_ne #case_64_taken_self_ne_join# 0 5000

.globl case_64_taken_self_be
.type case_64_taken_self_be,@function
case_64_taken_self_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_be_branch: jbe case_64_taken_self_be_taken
case_64_taken_self_be_fall:   movq %rcx, %rax
case_64_taken_self_be_jump:   jmp case_64_taken_self_be_join
case_64_taken_self_be_taken:  movq %rax, %rax
case_64_taken_self_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_be, .-case_64_taken_self_be
# FDATA: 0 [unknown] 0 1 case_64_taken_self_be 0 0 10000
# FDATA: 1 case_64_taken_self_be #case_64_taken_self_be_branch# 1 case_64_taken_self_be #case_64_taken_self_be_taken# 2400 5000
# FDATA: 1 case_64_taken_self_be #case_64_taken_self_be_branch# 1 case_64_taken_self_be #case_64_taken_self_be_fall# 0 5000
# FDATA: 1 case_64_taken_self_be #case_64_taken_self_be_jump# 1 case_64_taken_self_be #case_64_taken_self_be_join# 0 5000

.globl case_64_taken_self_a
.type case_64_taken_self_a,@function
case_64_taken_self_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_a_branch: ja case_64_taken_self_a_taken
case_64_taken_self_a_fall:   movq %rcx, %rax
case_64_taken_self_a_jump:   jmp case_64_taken_self_a_join
case_64_taken_self_a_taken:  movq %rax, %rax
case_64_taken_self_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_a, .-case_64_taken_self_a
# FDATA: 0 [unknown] 0 1 case_64_taken_self_a 0 0 10000
# FDATA: 1 case_64_taken_self_a #case_64_taken_self_a_branch# 1 case_64_taken_self_a #case_64_taken_self_a_taken# 2400 5000
# FDATA: 1 case_64_taken_self_a #case_64_taken_self_a_branch# 1 case_64_taken_self_a #case_64_taken_self_a_fall# 0 5000
# FDATA: 1 case_64_taken_self_a #case_64_taken_self_a_jump# 1 case_64_taken_self_a #case_64_taken_self_a_join# 0 5000

.globl case_64_taken_self_s
.type case_64_taken_self_s,@function
case_64_taken_self_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_s_branch: js case_64_taken_self_s_taken
case_64_taken_self_s_fall:   movq %rcx, %rax
case_64_taken_self_s_jump:   jmp case_64_taken_self_s_join
case_64_taken_self_s_taken:  movq %rax, %rax
case_64_taken_self_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_s, .-case_64_taken_self_s
# FDATA: 0 [unknown] 0 1 case_64_taken_self_s 0 0 10000
# FDATA: 1 case_64_taken_self_s #case_64_taken_self_s_branch# 1 case_64_taken_self_s #case_64_taken_self_s_taken# 2400 5000
# FDATA: 1 case_64_taken_self_s #case_64_taken_self_s_branch# 1 case_64_taken_self_s #case_64_taken_self_s_fall# 0 5000
# FDATA: 1 case_64_taken_self_s #case_64_taken_self_s_jump# 1 case_64_taken_self_s #case_64_taken_self_s_join# 0 5000

.globl case_64_taken_self_ns
.type case_64_taken_self_ns,@function
case_64_taken_self_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_ns_branch: jns case_64_taken_self_ns_taken
case_64_taken_self_ns_fall:   movq %rcx, %rax
case_64_taken_self_ns_jump:   jmp case_64_taken_self_ns_join
case_64_taken_self_ns_taken:  movq %rax, %rax
case_64_taken_self_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_ns, .-case_64_taken_self_ns
# FDATA: 0 [unknown] 0 1 case_64_taken_self_ns 0 0 10000
# FDATA: 1 case_64_taken_self_ns #case_64_taken_self_ns_branch# 1 case_64_taken_self_ns #case_64_taken_self_ns_taken# 2400 5000
# FDATA: 1 case_64_taken_self_ns #case_64_taken_self_ns_branch# 1 case_64_taken_self_ns #case_64_taken_self_ns_fall# 0 5000
# FDATA: 1 case_64_taken_self_ns #case_64_taken_self_ns_jump# 1 case_64_taken_self_ns #case_64_taken_self_ns_join# 0 5000

.globl case_64_taken_self_p
.type case_64_taken_self_p,@function
case_64_taken_self_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_p_branch: jp case_64_taken_self_p_taken
case_64_taken_self_p_fall:   movq %rcx, %rax
case_64_taken_self_p_jump:   jmp case_64_taken_self_p_join
case_64_taken_self_p_taken:  movq %rax, %rax
case_64_taken_self_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_p, .-case_64_taken_self_p
# FDATA: 0 [unknown] 0 1 case_64_taken_self_p 0 0 10000
# FDATA: 1 case_64_taken_self_p #case_64_taken_self_p_branch# 1 case_64_taken_self_p #case_64_taken_self_p_taken# 2400 5000
# FDATA: 1 case_64_taken_self_p #case_64_taken_self_p_branch# 1 case_64_taken_self_p #case_64_taken_self_p_fall# 0 5000
# FDATA: 1 case_64_taken_self_p #case_64_taken_self_p_jump# 1 case_64_taken_self_p #case_64_taken_self_p_join# 0 5000

.globl case_64_taken_self_np
.type case_64_taken_self_np,@function
case_64_taken_self_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_np_branch: jnp case_64_taken_self_np_taken
case_64_taken_self_np_fall:   movq %rcx, %rax
case_64_taken_self_np_jump:   jmp case_64_taken_self_np_join
case_64_taken_self_np_taken:  movq %rax, %rax
case_64_taken_self_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_np, .-case_64_taken_self_np
# FDATA: 0 [unknown] 0 1 case_64_taken_self_np 0 0 10000
# FDATA: 1 case_64_taken_self_np #case_64_taken_self_np_branch# 1 case_64_taken_self_np #case_64_taken_self_np_taken# 2400 5000
# FDATA: 1 case_64_taken_self_np #case_64_taken_self_np_branch# 1 case_64_taken_self_np #case_64_taken_self_np_fall# 0 5000
# FDATA: 1 case_64_taken_self_np #case_64_taken_self_np_jump# 1 case_64_taken_self_np #case_64_taken_self_np_join# 0 5000

.globl case_64_taken_self_l
.type case_64_taken_self_l,@function
case_64_taken_self_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_l_branch: jl case_64_taken_self_l_taken
case_64_taken_self_l_fall:   movq %rcx, %rax
case_64_taken_self_l_jump:   jmp case_64_taken_self_l_join
case_64_taken_self_l_taken:  movq %rax, %rax
case_64_taken_self_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_l, .-case_64_taken_self_l
# FDATA: 0 [unknown] 0 1 case_64_taken_self_l 0 0 10000
# FDATA: 1 case_64_taken_self_l #case_64_taken_self_l_branch# 1 case_64_taken_self_l #case_64_taken_self_l_taken# 2400 5000
# FDATA: 1 case_64_taken_self_l #case_64_taken_self_l_branch# 1 case_64_taken_self_l #case_64_taken_self_l_fall# 0 5000
# FDATA: 1 case_64_taken_self_l #case_64_taken_self_l_jump# 1 case_64_taken_self_l #case_64_taken_self_l_join# 0 5000

.globl case_64_taken_self_ge
.type case_64_taken_self_ge,@function
case_64_taken_self_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_ge_branch: jge case_64_taken_self_ge_taken
case_64_taken_self_ge_fall:   movq %rcx, %rax
case_64_taken_self_ge_jump:   jmp case_64_taken_self_ge_join
case_64_taken_self_ge_taken:  movq %rax, %rax
case_64_taken_self_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_ge, .-case_64_taken_self_ge
# FDATA: 0 [unknown] 0 1 case_64_taken_self_ge 0 0 10000
# FDATA: 1 case_64_taken_self_ge #case_64_taken_self_ge_branch# 1 case_64_taken_self_ge #case_64_taken_self_ge_taken# 2400 5000
# FDATA: 1 case_64_taken_self_ge #case_64_taken_self_ge_branch# 1 case_64_taken_self_ge #case_64_taken_self_ge_fall# 0 5000
# FDATA: 1 case_64_taken_self_ge #case_64_taken_self_ge_jump# 1 case_64_taken_self_ge #case_64_taken_self_ge_join# 0 5000

.globl case_64_taken_self_le
.type case_64_taken_self_le,@function
case_64_taken_self_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_le_branch: jle case_64_taken_self_le_taken
case_64_taken_self_le_fall:   movq %rcx, %rax
case_64_taken_self_le_jump:   jmp case_64_taken_self_le_join
case_64_taken_self_le_taken:  movq %rax, %rax
case_64_taken_self_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_le, .-case_64_taken_self_le
# FDATA: 0 [unknown] 0 1 case_64_taken_self_le 0 0 10000
# FDATA: 1 case_64_taken_self_le #case_64_taken_self_le_branch# 1 case_64_taken_self_le #case_64_taken_self_le_taken# 2400 5000
# FDATA: 1 case_64_taken_self_le #case_64_taken_self_le_branch# 1 case_64_taken_self_le #case_64_taken_self_le_fall# 0 5000
# FDATA: 1 case_64_taken_self_le #case_64_taken_self_le_jump# 1 case_64_taken_self_le #case_64_taken_self_le_join# 0 5000

.globl case_64_taken_self_g
.type case_64_taken_self_g,@function
case_64_taken_self_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_taken_self_g_branch: jg case_64_taken_self_g_taken
case_64_taken_self_g_fall:   movq %rcx, %rax
case_64_taken_self_g_jump:   jmp case_64_taken_self_g_join
case_64_taken_self_g_taken:  movq %rax, %rax
case_64_taken_self_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_taken_self_g, .-case_64_taken_self_g
# FDATA: 0 [unknown] 0 1 case_64_taken_self_g 0 0 10000
# FDATA: 1 case_64_taken_self_g #case_64_taken_self_g_branch# 1 case_64_taken_self_g #case_64_taken_self_g_taken# 2400 5000
# FDATA: 1 case_64_taken_self_g #case_64_taken_self_g_branch# 1 case_64_taken_self_g #case_64_taken_self_g_fall# 0 5000
# FDATA: 1 case_64_taken_self_g #case_64_taken_self_g_jump# 1 case_64_taken_self_g #case_64_taken_self_g_join# 0 5000

.globl case_64_fall_self_o
.type case_64_fall_self_o,@function
case_64_fall_self_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_o_branch: jo case_64_fall_self_o_taken
case_64_fall_self_o_fall:   movq %rax, %rax
case_64_fall_self_o_jump:   jmp case_64_fall_self_o_join
case_64_fall_self_o_taken:  movq %rdx, %rax
case_64_fall_self_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_o, .-case_64_fall_self_o
# FDATA: 0 [unknown] 0 1 case_64_fall_self_o 0 0 10000
# FDATA: 1 case_64_fall_self_o #case_64_fall_self_o_branch# 1 case_64_fall_self_o #case_64_fall_self_o_taken# 2400 5000
# FDATA: 1 case_64_fall_self_o #case_64_fall_self_o_branch# 1 case_64_fall_self_o #case_64_fall_self_o_fall# 0 5000
# FDATA: 1 case_64_fall_self_o #case_64_fall_self_o_jump# 1 case_64_fall_self_o #case_64_fall_self_o_join# 0 5000

.globl case_64_fall_self_no
.type case_64_fall_self_no,@function
case_64_fall_self_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_no_branch: jno case_64_fall_self_no_taken
case_64_fall_self_no_fall:   movq %rax, %rax
case_64_fall_self_no_jump:   jmp case_64_fall_self_no_join
case_64_fall_self_no_taken:  movq %rdx, %rax
case_64_fall_self_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_no, .-case_64_fall_self_no
# FDATA: 0 [unknown] 0 1 case_64_fall_self_no 0 0 10000
# FDATA: 1 case_64_fall_self_no #case_64_fall_self_no_branch# 1 case_64_fall_self_no #case_64_fall_self_no_taken# 2400 5000
# FDATA: 1 case_64_fall_self_no #case_64_fall_self_no_branch# 1 case_64_fall_self_no #case_64_fall_self_no_fall# 0 5000
# FDATA: 1 case_64_fall_self_no #case_64_fall_self_no_jump# 1 case_64_fall_self_no #case_64_fall_self_no_join# 0 5000

.globl case_64_fall_self_b
.type case_64_fall_self_b,@function
case_64_fall_self_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_b_branch: jb case_64_fall_self_b_taken
case_64_fall_self_b_fall:   movq %rax, %rax
case_64_fall_self_b_jump:   jmp case_64_fall_self_b_join
case_64_fall_self_b_taken:  movq %rdx, %rax
case_64_fall_self_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_b, .-case_64_fall_self_b
# FDATA: 0 [unknown] 0 1 case_64_fall_self_b 0 0 10000
# FDATA: 1 case_64_fall_self_b #case_64_fall_self_b_branch# 1 case_64_fall_self_b #case_64_fall_self_b_taken# 2400 5000
# FDATA: 1 case_64_fall_self_b #case_64_fall_self_b_branch# 1 case_64_fall_self_b #case_64_fall_self_b_fall# 0 5000
# FDATA: 1 case_64_fall_self_b #case_64_fall_self_b_jump# 1 case_64_fall_self_b #case_64_fall_self_b_join# 0 5000

.globl case_64_fall_self_ae
.type case_64_fall_self_ae,@function
case_64_fall_self_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_ae_branch: jae case_64_fall_self_ae_taken
case_64_fall_self_ae_fall:   movq %rax, %rax
case_64_fall_self_ae_jump:   jmp case_64_fall_self_ae_join
case_64_fall_self_ae_taken:  movq %rdx, %rax
case_64_fall_self_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_ae, .-case_64_fall_self_ae
# FDATA: 0 [unknown] 0 1 case_64_fall_self_ae 0 0 10000
# FDATA: 1 case_64_fall_self_ae #case_64_fall_self_ae_branch# 1 case_64_fall_self_ae #case_64_fall_self_ae_taken# 2400 5000
# FDATA: 1 case_64_fall_self_ae #case_64_fall_self_ae_branch# 1 case_64_fall_self_ae #case_64_fall_self_ae_fall# 0 5000
# FDATA: 1 case_64_fall_self_ae #case_64_fall_self_ae_jump# 1 case_64_fall_self_ae #case_64_fall_self_ae_join# 0 5000

.globl case_64_fall_self_e
.type case_64_fall_self_e,@function
case_64_fall_self_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_e_branch: je case_64_fall_self_e_taken
case_64_fall_self_e_fall:   movq %rax, %rax
case_64_fall_self_e_jump:   jmp case_64_fall_self_e_join
case_64_fall_self_e_taken:  movq %rdx, %rax
case_64_fall_self_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_e, .-case_64_fall_self_e
# FDATA: 0 [unknown] 0 1 case_64_fall_self_e 0 0 10000
# FDATA: 1 case_64_fall_self_e #case_64_fall_self_e_branch# 1 case_64_fall_self_e #case_64_fall_self_e_taken# 2400 5000
# FDATA: 1 case_64_fall_self_e #case_64_fall_self_e_branch# 1 case_64_fall_self_e #case_64_fall_self_e_fall# 0 5000
# FDATA: 1 case_64_fall_self_e #case_64_fall_self_e_jump# 1 case_64_fall_self_e #case_64_fall_self_e_join# 0 5000

.globl case_64_fall_self_ne
.type case_64_fall_self_ne,@function
case_64_fall_self_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_ne_branch: jne case_64_fall_self_ne_taken
case_64_fall_self_ne_fall:   movq %rax, %rax
case_64_fall_self_ne_jump:   jmp case_64_fall_self_ne_join
case_64_fall_self_ne_taken:  movq %rdx, %rax
case_64_fall_self_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_ne, .-case_64_fall_self_ne
# FDATA: 0 [unknown] 0 1 case_64_fall_self_ne 0 0 10000
# FDATA: 1 case_64_fall_self_ne #case_64_fall_self_ne_branch# 1 case_64_fall_self_ne #case_64_fall_self_ne_taken# 2400 5000
# FDATA: 1 case_64_fall_self_ne #case_64_fall_self_ne_branch# 1 case_64_fall_self_ne #case_64_fall_self_ne_fall# 0 5000
# FDATA: 1 case_64_fall_self_ne #case_64_fall_self_ne_jump# 1 case_64_fall_self_ne #case_64_fall_self_ne_join# 0 5000

.globl case_64_fall_self_be
.type case_64_fall_self_be,@function
case_64_fall_self_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_be_branch: jbe case_64_fall_self_be_taken
case_64_fall_self_be_fall:   movq %rax, %rax
case_64_fall_self_be_jump:   jmp case_64_fall_self_be_join
case_64_fall_self_be_taken:  movq %rdx, %rax
case_64_fall_self_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_be, .-case_64_fall_self_be
# FDATA: 0 [unknown] 0 1 case_64_fall_self_be 0 0 10000
# FDATA: 1 case_64_fall_self_be #case_64_fall_self_be_branch# 1 case_64_fall_self_be #case_64_fall_self_be_taken# 2400 5000
# FDATA: 1 case_64_fall_self_be #case_64_fall_self_be_branch# 1 case_64_fall_self_be #case_64_fall_self_be_fall# 0 5000
# FDATA: 1 case_64_fall_self_be #case_64_fall_self_be_jump# 1 case_64_fall_self_be #case_64_fall_self_be_join# 0 5000

.globl case_64_fall_self_a
.type case_64_fall_self_a,@function
case_64_fall_self_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_a_branch: ja case_64_fall_self_a_taken
case_64_fall_self_a_fall:   movq %rax, %rax
case_64_fall_self_a_jump:   jmp case_64_fall_self_a_join
case_64_fall_self_a_taken:  movq %rdx, %rax
case_64_fall_self_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_a, .-case_64_fall_self_a
# FDATA: 0 [unknown] 0 1 case_64_fall_self_a 0 0 10000
# FDATA: 1 case_64_fall_self_a #case_64_fall_self_a_branch# 1 case_64_fall_self_a #case_64_fall_self_a_taken# 2400 5000
# FDATA: 1 case_64_fall_self_a #case_64_fall_self_a_branch# 1 case_64_fall_self_a #case_64_fall_self_a_fall# 0 5000
# FDATA: 1 case_64_fall_self_a #case_64_fall_self_a_jump# 1 case_64_fall_self_a #case_64_fall_self_a_join# 0 5000

.globl case_64_fall_self_s
.type case_64_fall_self_s,@function
case_64_fall_self_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_s_branch: js case_64_fall_self_s_taken
case_64_fall_self_s_fall:   movq %rax, %rax
case_64_fall_self_s_jump:   jmp case_64_fall_self_s_join
case_64_fall_self_s_taken:  movq %rdx, %rax
case_64_fall_self_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_s, .-case_64_fall_self_s
# FDATA: 0 [unknown] 0 1 case_64_fall_self_s 0 0 10000
# FDATA: 1 case_64_fall_self_s #case_64_fall_self_s_branch# 1 case_64_fall_self_s #case_64_fall_self_s_taken# 2400 5000
# FDATA: 1 case_64_fall_self_s #case_64_fall_self_s_branch# 1 case_64_fall_self_s #case_64_fall_self_s_fall# 0 5000
# FDATA: 1 case_64_fall_self_s #case_64_fall_self_s_jump# 1 case_64_fall_self_s #case_64_fall_self_s_join# 0 5000

.globl case_64_fall_self_ns
.type case_64_fall_self_ns,@function
case_64_fall_self_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_ns_branch: jns case_64_fall_self_ns_taken
case_64_fall_self_ns_fall:   movq %rax, %rax
case_64_fall_self_ns_jump:   jmp case_64_fall_self_ns_join
case_64_fall_self_ns_taken:  movq %rdx, %rax
case_64_fall_self_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_ns, .-case_64_fall_self_ns
# FDATA: 0 [unknown] 0 1 case_64_fall_self_ns 0 0 10000
# FDATA: 1 case_64_fall_self_ns #case_64_fall_self_ns_branch# 1 case_64_fall_self_ns #case_64_fall_self_ns_taken# 2400 5000
# FDATA: 1 case_64_fall_self_ns #case_64_fall_self_ns_branch# 1 case_64_fall_self_ns #case_64_fall_self_ns_fall# 0 5000
# FDATA: 1 case_64_fall_self_ns #case_64_fall_self_ns_jump# 1 case_64_fall_self_ns #case_64_fall_self_ns_join# 0 5000

.globl case_64_fall_self_p
.type case_64_fall_self_p,@function
case_64_fall_self_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_p_branch: jp case_64_fall_self_p_taken
case_64_fall_self_p_fall:   movq %rax, %rax
case_64_fall_self_p_jump:   jmp case_64_fall_self_p_join
case_64_fall_self_p_taken:  movq %rdx, %rax
case_64_fall_self_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_p, .-case_64_fall_self_p
# FDATA: 0 [unknown] 0 1 case_64_fall_self_p 0 0 10000
# FDATA: 1 case_64_fall_self_p #case_64_fall_self_p_branch# 1 case_64_fall_self_p #case_64_fall_self_p_taken# 2400 5000
# FDATA: 1 case_64_fall_self_p #case_64_fall_self_p_branch# 1 case_64_fall_self_p #case_64_fall_self_p_fall# 0 5000
# FDATA: 1 case_64_fall_self_p #case_64_fall_self_p_jump# 1 case_64_fall_self_p #case_64_fall_self_p_join# 0 5000

.globl case_64_fall_self_np
.type case_64_fall_self_np,@function
case_64_fall_self_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_np_branch: jnp case_64_fall_self_np_taken
case_64_fall_self_np_fall:   movq %rax, %rax
case_64_fall_self_np_jump:   jmp case_64_fall_self_np_join
case_64_fall_self_np_taken:  movq %rdx, %rax
case_64_fall_self_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_np, .-case_64_fall_self_np
# FDATA: 0 [unknown] 0 1 case_64_fall_self_np 0 0 10000
# FDATA: 1 case_64_fall_self_np #case_64_fall_self_np_branch# 1 case_64_fall_self_np #case_64_fall_self_np_taken# 2400 5000
# FDATA: 1 case_64_fall_self_np #case_64_fall_self_np_branch# 1 case_64_fall_self_np #case_64_fall_self_np_fall# 0 5000
# FDATA: 1 case_64_fall_self_np #case_64_fall_self_np_jump# 1 case_64_fall_self_np #case_64_fall_self_np_join# 0 5000

.globl case_64_fall_self_l
.type case_64_fall_self_l,@function
case_64_fall_self_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_l_branch: jl case_64_fall_self_l_taken
case_64_fall_self_l_fall:   movq %rax, %rax
case_64_fall_self_l_jump:   jmp case_64_fall_self_l_join
case_64_fall_self_l_taken:  movq %rdx, %rax
case_64_fall_self_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_l, .-case_64_fall_self_l
# FDATA: 0 [unknown] 0 1 case_64_fall_self_l 0 0 10000
# FDATA: 1 case_64_fall_self_l #case_64_fall_self_l_branch# 1 case_64_fall_self_l #case_64_fall_self_l_taken# 2400 5000
# FDATA: 1 case_64_fall_self_l #case_64_fall_self_l_branch# 1 case_64_fall_self_l #case_64_fall_self_l_fall# 0 5000
# FDATA: 1 case_64_fall_self_l #case_64_fall_self_l_jump# 1 case_64_fall_self_l #case_64_fall_self_l_join# 0 5000

.globl case_64_fall_self_ge
.type case_64_fall_self_ge,@function
case_64_fall_self_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_ge_branch: jge case_64_fall_self_ge_taken
case_64_fall_self_ge_fall:   movq %rax, %rax
case_64_fall_self_ge_jump:   jmp case_64_fall_self_ge_join
case_64_fall_self_ge_taken:  movq %rdx, %rax
case_64_fall_self_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_ge, .-case_64_fall_self_ge
# FDATA: 0 [unknown] 0 1 case_64_fall_self_ge 0 0 10000
# FDATA: 1 case_64_fall_self_ge #case_64_fall_self_ge_branch# 1 case_64_fall_self_ge #case_64_fall_self_ge_taken# 2400 5000
# FDATA: 1 case_64_fall_self_ge #case_64_fall_self_ge_branch# 1 case_64_fall_self_ge #case_64_fall_self_ge_fall# 0 5000
# FDATA: 1 case_64_fall_self_ge #case_64_fall_self_ge_jump# 1 case_64_fall_self_ge #case_64_fall_self_ge_join# 0 5000

.globl case_64_fall_self_le
.type case_64_fall_self_le,@function
case_64_fall_self_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_le_branch: jle case_64_fall_self_le_taken
case_64_fall_self_le_fall:   movq %rax, %rax
case_64_fall_self_le_jump:   jmp case_64_fall_self_le_join
case_64_fall_self_le_taken:  movq %rdx, %rax
case_64_fall_self_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_le, .-case_64_fall_self_le
# FDATA: 0 [unknown] 0 1 case_64_fall_self_le 0 0 10000
# FDATA: 1 case_64_fall_self_le #case_64_fall_self_le_branch# 1 case_64_fall_self_le #case_64_fall_self_le_taken# 2400 5000
# FDATA: 1 case_64_fall_self_le #case_64_fall_self_le_branch# 1 case_64_fall_self_le #case_64_fall_self_le_fall# 0 5000
# FDATA: 1 case_64_fall_self_le #case_64_fall_self_le_jump# 1 case_64_fall_self_le #case_64_fall_self_le_join# 0 5000

.globl case_64_fall_self_g
.type case_64_fall_self_g,@function
case_64_fall_self_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_fall_self_g_branch: jg case_64_fall_self_g_taken
case_64_fall_self_g_fall:   movq %rax, %rax
case_64_fall_self_g_jump:   jmp case_64_fall_self_g_join
case_64_fall_self_g_taken:  movq %rdx, %rax
case_64_fall_self_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_fall_self_g, .-case_64_fall_self_g
# FDATA: 0 [unknown] 0 1 case_64_fall_self_g 0 0 10000
# FDATA: 1 case_64_fall_self_g #case_64_fall_self_g_branch# 1 case_64_fall_self_g #case_64_fall_self_g_taken# 2400 5000
# FDATA: 1 case_64_fall_self_g #case_64_fall_self_g_branch# 1 case_64_fall_self_g #case_64_fall_self_g_fall# 0 5000
# FDATA: 1 case_64_fall_self_g #case_64_fall_self_g_jump# 1 case_64_fall_self_g #case_64_fall_self_g_join# 0 5000

.globl case_64_same_o
.type case_64_same_o,@function
case_64_same_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_o_branch: jo case_64_same_o_taken
case_64_same_o_fall:   movq %rdx, %rax
case_64_same_o_jump:   jmp case_64_same_o_join
case_64_same_o_taken:  movq %rdx, %rax
case_64_same_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_o, .-case_64_same_o
# FDATA: 0 [unknown] 0 1 case_64_same_o 0 0 10000
# FDATA: 1 case_64_same_o #case_64_same_o_branch# 1 case_64_same_o #case_64_same_o_taken# 2400 5000
# FDATA: 1 case_64_same_o #case_64_same_o_branch# 1 case_64_same_o #case_64_same_o_fall# 0 5000
# FDATA: 1 case_64_same_o #case_64_same_o_jump# 1 case_64_same_o #case_64_same_o_join# 0 5000

.globl case_64_same_no
.type case_64_same_no,@function
case_64_same_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_no_branch: jno case_64_same_no_taken
case_64_same_no_fall:   movq %rdx, %rax
case_64_same_no_jump:   jmp case_64_same_no_join
case_64_same_no_taken:  movq %rdx, %rax
case_64_same_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_no, .-case_64_same_no
# FDATA: 0 [unknown] 0 1 case_64_same_no 0 0 10000
# FDATA: 1 case_64_same_no #case_64_same_no_branch# 1 case_64_same_no #case_64_same_no_taken# 2400 5000
# FDATA: 1 case_64_same_no #case_64_same_no_branch# 1 case_64_same_no #case_64_same_no_fall# 0 5000
# FDATA: 1 case_64_same_no #case_64_same_no_jump# 1 case_64_same_no #case_64_same_no_join# 0 5000

.globl case_64_same_b
.type case_64_same_b,@function
case_64_same_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_b_branch: jb case_64_same_b_taken
case_64_same_b_fall:   movq %rdx, %rax
case_64_same_b_jump:   jmp case_64_same_b_join
case_64_same_b_taken:  movq %rdx, %rax
case_64_same_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_b, .-case_64_same_b
# FDATA: 0 [unknown] 0 1 case_64_same_b 0 0 10000
# FDATA: 1 case_64_same_b #case_64_same_b_branch# 1 case_64_same_b #case_64_same_b_taken# 2400 5000
# FDATA: 1 case_64_same_b #case_64_same_b_branch# 1 case_64_same_b #case_64_same_b_fall# 0 5000
# FDATA: 1 case_64_same_b #case_64_same_b_jump# 1 case_64_same_b #case_64_same_b_join# 0 5000

.globl case_64_same_ae
.type case_64_same_ae,@function
case_64_same_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_ae_branch: jae case_64_same_ae_taken
case_64_same_ae_fall:   movq %rdx, %rax
case_64_same_ae_jump:   jmp case_64_same_ae_join
case_64_same_ae_taken:  movq %rdx, %rax
case_64_same_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_ae, .-case_64_same_ae
# FDATA: 0 [unknown] 0 1 case_64_same_ae 0 0 10000
# FDATA: 1 case_64_same_ae #case_64_same_ae_branch# 1 case_64_same_ae #case_64_same_ae_taken# 2400 5000
# FDATA: 1 case_64_same_ae #case_64_same_ae_branch# 1 case_64_same_ae #case_64_same_ae_fall# 0 5000
# FDATA: 1 case_64_same_ae #case_64_same_ae_jump# 1 case_64_same_ae #case_64_same_ae_join# 0 5000

.globl case_64_same_e
.type case_64_same_e,@function
case_64_same_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_e_branch: je case_64_same_e_taken
case_64_same_e_fall:   movq %rdx, %rax
case_64_same_e_jump:   jmp case_64_same_e_join
case_64_same_e_taken:  movq %rdx, %rax
case_64_same_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_e, .-case_64_same_e
# FDATA: 0 [unknown] 0 1 case_64_same_e 0 0 10000
# FDATA: 1 case_64_same_e #case_64_same_e_branch# 1 case_64_same_e #case_64_same_e_taken# 2400 5000
# FDATA: 1 case_64_same_e #case_64_same_e_branch# 1 case_64_same_e #case_64_same_e_fall# 0 5000
# FDATA: 1 case_64_same_e #case_64_same_e_jump# 1 case_64_same_e #case_64_same_e_join# 0 5000

.globl case_64_same_ne
.type case_64_same_ne,@function
case_64_same_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_ne_branch: jne case_64_same_ne_taken
case_64_same_ne_fall:   movq %rdx, %rax
case_64_same_ne_jump:   jmp case_64_same_ne_join
case_64_same_ne_taken:  movq %rdx, %rax
case_64_same_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_ne, .-case_64_same_ne
# FDATA: 0 [unknown] 0 1 case_64_same_ne 0 0 10000
# FDATA: 1 case_64_same_ne #case_64_same_ne_branch# 1 case_64_same_ne #case_64_same_ne_taken# 2400 5000
# FDATA: 1 case_64_same_ne #case_64_same_ne_branch# 1 case_64_same_ne #case_64_same_ne_fall# 0 5000
# FDATA: 1 case_64_same_ne #case_64_same_ne_jump# 1 case_64_same_ne #case_64_same_ne_join# 0 5000

.globl case_64_same_be
.type case_64_same_be,@function
case_64_same_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_be_branch: jbe case_64_same_be_taken
case_64_same_be_fall:   movq %rdx, %rax
case_64_same_be_jump:   jmp case_64_same_be_join
case_64_same_be_taken:  movq %rdx, %rax
case_64_same_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_be, .-case_64_same_be
# FDATA: 0 [unknown] 0 1 case_64_same_be 0 0 10000
# FDATA: 1 case_64_same_be #case_64_same_be_branch# 1 case_64_same_be #case_64_same_be_taken# 2400 5000
# FDATA: 1 case_64_same_be #case_64_same_be_branch# 1 case_64_same_be #case_64_same_be_fall# 0 5000
# FDATA: 1 case_64_same_be #case_64_same_be_jump# 1 case_64_same_be #case_64_same_be_join# 0 5000

.globl case_64_same_a
.type case_64_same_a,@function
case_64_same_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_a_branch: ja case_64_same_a_taken
case_64_same_a_fall:   movq %rdx, %rax
case_64_same_a_jump:   jmp case_64_same_a_join
case_64_same_a_taken:  movq %rdx, %rax
case_64_same_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_a, .-case_64_same_a
# FDATA: 0 [unknown] 0 1 case_64_same_a 0 0 10000
# FDATA: 1 case_64_same_a #case_64_same_a_branch# 1 case_64_same_a #case_64_same_a_taken# 2400 5000
# FDATA: 1 case_64_same_a #case_64_same_a_branch# 1 case_64_same_a #case_64_same_a_fall# 0 5000
# FDATA: 1 case_64_same_a #case_64_same_a_jump# 1 case_64_same_a #case_64_same_a_join# 0 5000

.globl case_64_same_s
.type case_64_same_s,@function
case_64_same_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_s_branch: js case_64_same_s_taken
case_64_same_s_fall:   movq %rdx, %rax
case_64_same_s_jump:   jmp case_64_same_s_join
case_64_same_s_taken:  movq %rdx, %rax
case_64_same_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_s, .-case_64_same_s
# FDATA: 0 [unknown] 0 1 case_64_same_s 0 0 10000
# FDATA: 1 case_64_same_s #case_64_same_s_branch# 1 case_64_same_s #case_64_same_s_taken# 2400 5000
# FDATA: 1 case_64_same_s #case_64_same_s_branch# 1 case_64_same_s #case_64_same_s_fall# 0 5000
# FDATA: 1 case_64_same_s #case_64_same_s_jump# 1 case_64_same_s #case_64_same_s_join# 0 5000

.globl case_64_same_ns
.type case_64_same_ns,@function
case_64_same_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_ns_branch: jns case_64_same_ns_taken
case_64_same_ns_fall:   movq %rdx, %rax
case_64_same_ns_jump:   jmp case_64_same_ns_join
case_64_same_ns_taken:  movq %rdx, %rax
case_64_same_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_ns, .-case_64_same_ns
# FDATA: 0 [unknown] 0 1 case_64_same_ns 0 0 10000
# FDATA: 1 case_64_same_ns #case_64_same_ns_branch# 1 case_64_same_ns #case_64_same_ns_taken# 2400 5000
# FDATA: 1 case_64_same_ns #case_64_same_ns_branch# 1 case_64_same_ns #case_64_same_ns_fall# 0 5000
# FDATA: 1 case_64_same_ns #case_64_same_ns_jump# 1 case_64_same_ns #case_64_same_ns_join# 0 5000

.globl case_64_same_p
.type case_64_same_p,@function
case_64_same_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_p_branch: jp case_64_same_p_taken
case_64_same_p_fall:   movq %rdx, %rax
case_64_same_p_jump:   jmp case_64_same_p_join
case_64_same_p_taken:  movq %rdx, %rax
case_64_same_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_p, .-case_64_same_p
# FDATA: 0 [unknown] 0 1 case_64_same_p 0 0 10000
# FDATA: 1 case_64_same_p #case_64_same_p_branch# 1 case_64_same_p #case_64_same_p_taken# 2400 5000
# FDATA: 1 case_64_same_p #case_64_same_p_branch# 1 case_64_same_p #case_64_same_p_fall# 0 5000
# FDATA: 1 case_64_same_p #case_64_same_p_jump# 1 case_64_same_p #case_64_same_p_join# 0 5000

.globl case_64_same_np
.type case_64_same_np,@function
case_64_same_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_np_branch: jnp case_64_same_np_taken
case_64_same_np_fall:   movq %rdx, %rax
case_64_same_np_jump:   jmp case_64_same_np_join
case_64_same_np_taken:  movq %rdx, %rax
case_64_same_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_np, .-case_64_same_np
# FDATA: 0 [unknown] 0 1 case_64_same_np 0 0 10000
# FDATA: 1 case_64_same_np #case_64_same_np_branch# 1 case_64_same_np #case_64_same_np_taken# 2400 5000
# FDATA: 1 case_64_same_np #case_64_same_np_branch# 1 case_64_same_np #case_64_same_np_fall# 0 5000
# FDATA: 1 case_64_same_np #case_64_same_np_jump# 1 case_64_same_np #case_64_same_np_join# 0 5000

.globl case_64_same_l
.type case_64_same_l,@function
case_64_same_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_l_branch: jl case_64_same_l_taken
case_64_same_l_fall:   movq %rdx, %rax
case_64_same_l_jump:   jmp case_64_same_l_join
case_64_same_l_taken:  movq %rdx, %rax
case_64_same_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_l, .-case_64_same_l
# FDATA: 0 [unknown] 0 1 case_64_same_l 0 0 10000
# FDATA: 1 case_64_same_l #case_64_same_l_branch# 1 case_64_same_l #case_64_same_l_taken# 2400 5000
# FDATA: 1 case_64_same_l #case_64_same_l_branch# 1 case_64_same_l #case_64_same_l_fall# 0 5000
# FDATA: 1 case_64_same_l #case_64_same_l_jump# 1 case_64_same_l #case_64_same_l_join# 0 5000

.globl case_64_same_ge
.type case_64_same_ge,@function
case_64_same_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_ge_branch: jge case_64_same_ge_taken
case_64_same_ge_fall:   movq %rdx, %rax
case_64_same_ge_jump:   jmp case_64_same_ge_join
case_64_same_ge_taken:  movq %rdx, %rax
case_64_same_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_ge, .-case_64_same_ge
# FDATA: 0 [unknown] 0 1 case_64_same_ge 0 0 10000
# FDATA: 1 case_64_same_ge #case_64_same_ge_branch# 1 case_64_same_ge #case_64_same_ge_taken# 2400 5000
# FDATA: 1 case_64_same_ge #case_64_same_ge_branch# 1 case_64_same_ge #case_64_same_ge_fall# 0 5000
# FDATA: 1 case_64_same_ge #case_64_same_ge_jump# 1 case_64_same_ge #case_64_same_ge_join# 0 5000

.globl case_64_same_le
.type case_64_same_le,@function
case_64_same_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_le_branch: jle case_64_same_le_taken
case_64_same_le_fall:   movq %rdx, %rax
case_64_same_le_jump:   jmp case_64_same_le_join
case_64_same_le_taken:  movq %rdx, %rax
case_64_same_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_le, .-case_64_same_le
# FDATA: 0 [unknown] 0 1 case_64_same_le 0 0 10000
# FDATA: 1 case_64_same_le #case_64_same_le_branch# 1 case_64_same_le #case_64_same_le_taken# 2400 5000
# FDATA: 1 case_64_same_le #case_64_same_le_branch# 1 case_64_same_le #case_64_same_le_fall# 0 5000
# FDATA: 1 case_64_same_le #case_64_same_le_jump# 1 case_64_same_le #case_64_same_le_join# 0 5000

.globl case_64_same_g
.type case_64_same_g,@function
case_64_same_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_same_g_branch: jg case_64_same_g_taken
case_64_same_g_fall:   movq %rdx, %rax
case_64_same_g_jump:   jmp case_64_same_g_join
case_64_same_g_taken:  movq %rdx, %rax
case_64_same_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_same_g, .-case_64_same_g
# FDATA: 0 [unknown] 0 1 case_64_same_g 0 0 10000
# FDATA: 1 case_64_same_g #case_64_same_g_branch# 1 case_64_same_g #case_64_same_g_taken# 2400 5000
# FDATA: 1 case_64_same_g #case_64_same_g_branch# 1 case_64_same_g #case_64_same_g_fall# 0 5000
# FDATA: 1 case_64_same_g #case_64_same_g_jump# 1 case_64_same_g #case_64_same_g_join# 0 5000

.globl case_64_both_self_o
.type case_64_both_self_o,@function
case_64_both_self_o:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_o_branch: jo case_64_both_self_o_taken
case_64_both_self_o_fall:   movq %rax, %rax
case_64_both_self_o_jump:   jmp case_64_both_self_o_join
case_64_both_self_o_taken:  movq %rax, %rax
case_64_both_self_o_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_o, .-case_64_both_self_o
# FDATA: 0 [unknown] 0 1 case_64_both_self_o 0 0 10000
# FDATA: 1 case_64_both_self_o #case_64_both_self_o_branch# 1 case_64_both_self_o #case_64_both_self_o_taken# 2400 5000
# FDATA: 1 case_64_both_self_o #case_64_both_self_o_branch# 1 case_64_both_self_o #case_64_both_self_o_fall# 0 5000
# FDATA: 1 case_64_both_self_o #case_64_both_self_o_jump# 1 case_64_both_self_o #case_64_both_self_o_join# 0 5000

.globl case_64_both_self_no
.type case_64_both_self_no,@function
case_64_both_self_no:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_no_branch: jno case_64_both_self_no_taken
case_64_both_self_no_fall:   movq %rax, %rax
case_64_both_self_no_jump:   jmp case_64_both_self_no_join
case_64_both_self_no_taken:  movq %rax, %rax
case_64_both_self_no_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_no, .-case_64_both_self_no
# FDATA: 0 [unknown] 0 1 case_64_both_self_no 0 0 10000
# FDATA: 1 case_64_both_self_no #case_64_both_self_no_branch# 1 case_64_both_self_no #case_64_both_self_no_taken# 2400 5000
# FDATA: 1 case_64_both_self_no #case_64_both_self_no_branch# 1 case_64_both_self_no #case_64_both_self_no_fall# 0 5000
# FDATA: 1 case_64_both_self_no #case_64_both_self_no_jump# 1 case_64_both_self_no #case_64_both_self_no_join# 0 5000

.globl case_64_both_self_b
.type case_64_both_self_b,@function
case_64_both_self_b:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_b_branch: jb case_64_both_self_b_taken
case_64_both_self_b_fall:   movq %rax, %rax
case_64_both_self_b_jump:   jmp case_64_both_self_b_join
case_64_both_self_b_taken:  movq %rax, %rax
case_64_both_self_b_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_b, .-case_64_both_self_b
# FDATA: 0 [unknown] 0 1 case_64_both_self_b 0 0 10000
# FDATA: 1 case_64_both_self_b #case_64_both_self_b_branch# 1 case_64_both_self_b #case_64_both_self_b_taken# 2400 5000
# FDATA: 1 case_64_both_self_b #case_64_both_self_b_branch# 1 case_64_both_self_b #case_64_both_self_b_fall# 0 5000
# FDATA: 1 case_64_both_self_b #case_64_both_self_b_jump# 1 case_64_both_self_b #case_64_both_self_b_join# 0 5000

.globl case_64_both_self_ae
.type case_64_both_self_ae,@function
case_64_both_self_ae:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_ae_branch: jae case_64_both_self_ae_taken
case_64_both_self_ae_fall:   movq %rax, %rax
case_64_both_self_ae_jump:   jmp case_64_both_self_ae_join
case_64_both_self_ae_taken:  movq %rax, %rax
case_64_both_self_ae_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_ae, .-case_64_both_self_ae
# FDATA: 0 [unknown] 0 1 case_64_both_self_ae 0 0 10000
# FDATA: 1 case_64_both_self_ae #case_64_both_self_ae_branch# 1 case_64_both_self_ae #case_64_both_self_ae_taken# 2400 5000
# FDATA: 1 case_64_both_self_ae #case_64_both_self_ae_branch# 1 case_64_both_self_ae #case_64_both_self_ae_fall# 0 5000
# FDATA: 1 case_64_both_self_ae #case_64_both_self_ae_jump# 1 case_64_both_self_ae #case_64_both_self_ae_join# 0 5000

.globl case_64_both_self_e
.type case_64_both_self_e,@function
case_64_both_self_e:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_e_branch: je case_64_both_self_e_taken
case_64_both_self_e_fall:   movq %rax, %rax
case_64_both_self_e_jump:   jmp case_64_both_self_e_join
case_64_both_self_e_taken:  movq %rax, %rax
case_64_both_self_e_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_e, .-case_64_both_self_e
# FDATA: 0 [unknown] 0 1 case_64_both_self_e 0 0 10000
# FDATA: 1 case_64_both_self_e #case_64_both_self_e_branch# 1 case_64_both_self_e #case_64_both_self_e_taken# 2400 5000
# FDATA: 1 case_64_both_self_e #case_64_both_self_e_branch# 1 case_64_both_self_e #case_64_both_self_e_fall# 0 5000
# FDATA: 1 case_64_both_self_e #case_64_both_self_e_jump# 1 case_64_both_self_e #case_64_both_self_e_join# 0 5000

.globl case_64_both_self_ne
.type case_64_both_self_ne,@function
case_64_both_self_ne:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_ne_branch: jne case_64_both_self_ne_taken
case_64_both_self_ne_fall:   movq %rax, %rax
case_64_both_self_ne_jump:   jmp case_64_both_self_ne_join
case_64_both_self_ne_taken:  movq %rax, %rax
case_64_both_self_ne_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_ne, .-case_64_both_self_ne
# FDATA: 0 [unknown] 0 1 case_64_both_self_ne 0 0 10000
# FDATA: 1 case_64_both_self_ne #case_64_both_self_ne_branch# 1 case_64_both_self_ne #case_64_both_self_ne_taken# 2400 5000
# FDATA: 1 case_64_both_self_ne #case_64_both_self_ne_branch# 1 case_64_both_self_ne #case_64_both_self_ne_fall# 0 5000
# FDATA: 1 case_64_both_self_ne #case_64_both_self_ne_jump# 1 case_64_both_self_ne #case_64_both_self_ne_join# 0 5000

.globl case_64_both_self_be
.type case_64_both_self_be,@function
case_64_both_self_be:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_be_branch: jbe case_64_both_self_be_taken
case_64_both_self_be_fall:   movq %rax, %rax
case_64_both_self_be_jump:   jmp case_64_both_self_be_join
case_64_both_self_be_taken:  movq %rax, %rax
case_64_both_self_be_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_be, .-case_64_both_self_be
# FDATA: 0 [unknown] 0 1 case_64_both_self_be 0 0 10000
# FDATA: 1 case_64_both_self_be #case_64_both_self_be_branch# 1 case_64_both_self_be #case_64_both_self_be_taken# 2400 5000
# FDATA: 1 case_64_both_self_be #case_64_both_self_be_branch# 1 case_64_both_self_be #case_64_both_self_be_fall# 0 5000
# FDATA: 1 case_64_both_self_be #case_64_both_self_be_jump# 1 case_64_both_self_be #case_64_both_self_be_join# 0 5000

.globl case_64_both_self_a
.type case_64_both_self_a,@function
case_64_both_self_a:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_a_branch: ja case_64_both_self_a_taken
case_64_both_self_a_fall:   movq %rax, %rax
case_64_both_self_a_jump:   jmp case_64_both_self_a_join
case_64_both_self_a_taken:  movq %rax, %rax
case_64_both_self_a_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_a, .-case_64_both_self_a
# FDATA: 0 [unknown] 0 1 case_64_both_self_a 0 0 10000
# FDATA: 1 case_64_both_self_a #case_64_both_self_a_branch# 1 case_64_both_self_a #case_64_both_self_a_taken# 2400 5000
# FDATA: 1 case_64_both_self_a #case_64_both_self_a_branch# 1 case_64_both_self_a #case_64_both_self_a_fall# 0 5000
# FDATA: 1 case_64_both_self_a #case_64_both_self_a_jump# 1 case_64_both_self_a #case_64_both_self_a_join# 0 5000

.globl case_64_both_self_s
.type case_64_both_self_s,@function
case_64_both_self_s:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_s_branch: js case_64_both_self_s_taken
case_64_both_self_s_fall:   movq %rax, %rax
case_64_both_self_s_jump:   jmp case_64_both_self_s_join
case_64_both_self_s_taken:  movq %rax, %rax
case_64_both_self_s_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_s, .-case_64_both_self_s
# FDATA: 0 [unknown] 0 1 case_64_both_self_s 0 0 10000
# FDATA: 1 case_64_both_self_s #case_64_both_self_s_branch# 1 case_64_both_self_s #case_64_both_self_s_taken# 2400 5000
# FDATA: 1 case_64_both_self_s #case_64_both_self_s_branch# 1 case_64_both_self_s #case_64_both_self_s_fall# 0 5000
# FDATA: 1 case_64_both_self_s #case_64_both_self_s_jump# 1 case_64_both_self_s #case_64_both_self_s_join# 0 5000

.globl case_64_both_self_ns
.type case_64_both_self_ns,@function
case_64_both_self_ns:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_ns_branch: jns case_64_both_self_ns_taken
case_64_both_self_ns_fall:   movq %rax, %rax
case_64_both_self_ns_jump:   jmp case_64_both_self_ns_join
case_64_both_self_ns_taken:  movq %rax, %rax
case_64_both_self_ns_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_ns, .-case_64_both_self_ns
# FDATA: 0 [unknown] 0 1 case_64_both_self_ns 0 0 10000
# FDATA: 1 case_64_both_self_ns #case_64_both_self_ns_branch# 1 case_64_both_self_ns #case_64_both_self_ns_taken# 2400 5000
# FDATA: 1 case_64_both_self_ns #case_64_both_self_ns_branch# 1 case_64_both_self_ns #case_64_both_self_ns_fall# 0 5000
# FDATA: 1 case_64_both_self_ns #case_64_both_self_ns_jump# 1 case_64_both_self_ns #case_64_both_self_ns_join# 0 5000

.globl case_64_both_self_p
.type case_64_both_self_p,@function
case_64_both_self_p:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_p_branch: jp case_64_both_self_p_taken
case_64_both_self_p_fall:   movq %rax, %rax
case_64_both_self_p_jump:   jmp case_64_both_self_p_join
case_64_both_self_p_taken:  movq %rax, %rax
case_64_both_self_p_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_p, .-case_64_both_self_p
# FDATA: 0 [unknown] 0 1 case_64_both_self_p 0 0 10000
# FDATA: 1 case_64_both_self_p #case_64_both_self_p_branch# 1 case_64_both_self_p #case_64_both_self_p_taken# 2400 5000
# FDATA: 1 case_64_both_self_p #case_64_both_self_p_branch# 1 case_64_both_self_p #case_64_both_self_p_fall# 0 5000
# FDATA: 1 case_64_both_self_p #case_64_both_self_p_jump# 1 case_64_both_self_p #case_64_both_self_p_join# 0 5000

.globl case_64_both_self_np
.type case_64_both_self_np,@function
case_64_both_self_np:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_np_branch: jnp case_64_both_self_np_taken
case_64_both_self_np_fall:   movq %rax, %rax
case_64_both_self_np_jump:   jmp case_64_both_self_np_join
case_64_both_self_np_taken:  movq %rax, %rax
case_64_both_self_np_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_np, .-case_64_both_self_np
# FDATA: 0 [unknown] 0 1 case_64_both_self_np 0 0 10000
# FDATA: 1 case_64_both_self_np #case_64_both_self_np_branch# 1 case_64_both_self_np #case_64_both_self_np_taken# 2400 5000
# FDATA: 1 case_64_both_self_np #case_64_both_self_np_branch# 1 case_64_both_self_np #case_64_both_self_np_fall# 0 5000
# FDATA: 1 case_64_both_self_np #case_64_both_self_np_jump# 1 case_64_both_self_np #case_64_both_self_np_join# 0 5000

.globl case_64_both_self_l
.type case_64_both_self_l,@function
case_64_both_self_l:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_l_branch: jl case_64_both_self_l_taken
case_64_both_self_l_fall:   movq %rax, %rax
case_64_both_self_l_jump:   jmp case_64_both_self_l_join
case_64_both_self_l_taken:  movq %rax, %rax
case_64_both_self_l_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_l, .-case_64_both_self_l
# FDATA: 0 [unknown] 0 1 case_64_both_self_l 0 0 10000
# FDATA: 1 case_64_both_self_l #case_64_both_self_l_branch# 1 case_64_both_self_l #case_64_both_self_l_taken# 2400 5000
# FDATA: 1 case_64_both_self_l #case_64_both_self_l_branch# 1 case_64_both_self_l #case_64_both_self_l_fall# 0 5000
# FDATA: 1 case_64_both_self_l #case_64_both_self_l_jump# 1 case_64_both_self_l #case_64_both_self_l_join# 0 5000

.globl case_64_both_self_ge
.type case_64_both_self_ge,@function
case_64_both_self_ge:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_ge_branch: jge case_64_both_self_ge_taken
case_64_both_self_ge_fall:   movq %rax, %rax
case_64_both_self_ge_jump:   jmp case_64_both_self_ge_join
case_64_both_self_ge_taken:  movq %rax, %rax
case_64_both_self_ge_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_ge, .-case_64_both_self_ge
# FDATA: 0 [unknown] 0 1 case_64_both_self_ge 0 0 10000
# FDATA: 1 case_64_both_self_ge #case_64_both_self_ge_branch# 1 case_64_both_self_ge #case_64_both_self_ge_taken# 2400 5000
# FDATA: 1 case_64_both_self_ge #case_64_both_self_ge_branch# 1 case_64_both_self_ge #case_64_both_self_ge_fall# 0 5000
# FDATA: 1 case_64_both_self_ge #case_64_both_self_ge_jump# 1 case_64_both_self_ge #case_64_both_self_ge_join# 0 5000

.globl case_64_both_self_le
.type case_64_both_self_le,@function
case_64_both_self_le:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_le_branch: jle case_64_both_self_le_taken
case_64_both_self_le_fall:   movq %rax, %rax
case_64_both_self_le_jump:   jmp case_64_both_self_le_join
case_64_both_self_le_taken:  movq %rax, %rax
case_64_both_self_le_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_le, .-case_64_both_self_le
# FDATA: 0 [unknown] 0 1 case_64_both_self_le 0 0 10000
# FDATA: 1 case_64_both_self_le #case_64_both_self_le_branch# 1 case_64_both_self_le #case_64_both_self_le_taken# 2400 5000
# FDATA: 1 case_64_both_self_le #case_64_both_self_le_branch# 1 case_64_both_self_le #case_64_both_self_le_fall# 0 5000
# FDATA: 1 case_64_both_self_le #case_64_both_self_le_jump# 1 case_64_both_self_le #case_64_both_self_le_join# 0 5000

.globl case_64_both_self_g
.type case_64_both_self_g,@function
case_64_both_self_g:
  movq %r8, %rax
  cmpq %rsi, %rdi
case_64_both_self_g_branch: jg case_64_both_self_g_taken
case_64_both_self_g_fall:   movq %rax, %rax
case_64_both_self_g_jump:   jmp case_64_both_self_g_join
case_64_both_self_g_taken:  movq %rax, %rax
case_64_both_self_g_join:
  pushfq
  popq %rdx
  andl $0x8d5, %edx
  retq
.size case_64_both_self_g, .-case_64_both_self_g
# FDATA: 0 [unknown] 0 1 case_64_both_self_g 0 0 10000
# FDATA: 1 case_64_both_self_g #case_64_both_self_g_branch# 1 case_64_both_self_g #case_64_both_self_g_taken# 2400 5000
# FDATA: 1 case_64_both_self_g #case_64_both_self_g_branch# 1 case_64_both_self_g #case_64_both_self_g_fall# 0 5000
# FDATA: 1 case_64_both_self_g #case_64_both_self_g_jump# 1 case_64_both_self_g #case_64_both_self_g_join# 0 5000
.section .note.GNU-stack,"",@progbits
