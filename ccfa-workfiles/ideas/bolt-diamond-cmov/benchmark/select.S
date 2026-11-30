.text
.p2align 4
.globl select_scalar
.type select_scalar, @function
select_scalar:
  testl %edi, %edi
  jne .Lscalar_true
  movq %rdx, %rax
  jmp .Lscalar_join
.Lscalar_true:
  movq %rsi, %rax
.Lscalar_join:
  ret
.size select_scalar, .-select_scalar

.p2align 4
.globl select_projection
.type select_projection, @function
select_projection:
  testq %r8, %r8
  je .Lprojection_done
  xorl %eax, %eax
.Lprojection_loop:
  movq (%rsi,%rax,8), %r9
  movq (%rdx,%rax,8), %r10
  cmpb $0, (%rdi,%rax)
  jne .Lprojection_true
  movq %r10, %r11
  jmp .Lprojection_join
.Lprojection_true:
  movq %r9, %r11
.Lprojection_join:
  movq %r11, (%rcx,%rax,8)
  incq %rax
  cmpq %r8, %rax
  jne .Lprojection_loop
.Lprojection_done:
  ret
.size select_projection, .-select_projection

.section .note.GNU-stack,"",@progbits
