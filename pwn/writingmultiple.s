.intel_syntax noprefix
.global _start

_start:
 mov rax,1
 mov rdi,1
 lea rsi,[s1]
 lea rdx,[s1length]
 syscall

 mov rax,1
 mov rdi,1
 lea rsi,[s2]
 lea rdx,[s2length]
 syscall

 mov rax,60
 mov rdi,0
 syscall


.data
s1: .ascii "Hello, world\n"
s1length= . - s1
s2: .ascii "You big beautiful world\n"
s2length= . - s2
