.intel_syntax noprefix

.global _start

_start:
 mov rax,1
 mov rdi,1
 lea rsi,[hellostring]
 mov rdx,5
 syscall

.data
hellostring: .byte 'H','e','l','l','o'




 ;# system call code : rax
 ;# RDI
 ;# RSI
 ;# RDX
 ;# RCX
 ;# R8
 ;# R9

 ;# system call (WRITE, TERMINAL, ADDR, LEN)