.intel_syntax noprefix

.global _start

_start:
 mov rax,rdi

loop:
 mov cl,[rdi]
 