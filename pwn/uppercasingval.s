.intel_syntax noprefix

.global _start

_start:
 mov rdi,0x77
 call upper_case
 mov rdi,rax
 mov rax,60
 syscall

upper_case:
 mov rax,rdi
 and rax,0xDF
 ret