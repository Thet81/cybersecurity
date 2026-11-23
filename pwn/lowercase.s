
.intel_syntax noprefix

.global _start
.global _func

_start:
 mov rdi,3
 call _func
 

_func:
 mov rax,rdi
 or rax,0x40
 mov rdi,rax
 mov rax,60
 syscall

