.intel_syntax noprefix
.global solve

solve:
 mov rax,1
 mov rdi,1
 mov rcx,rsp
 add rcx,0x40
 mov rsi,rcx
 mov rdx,128
 syscall