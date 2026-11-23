.intel_syntax noprefix

.global _start

_start:
 mov rdi,[rsp+16]
 mov rsi,0x234556
 call loop

loop:
 mov al,BYTE PTR [rsi]
 cmp al,BYTE PTR [rdi]
 jne fail
 cmp al,0x0
 je success
 inc rsi
 inc rdi
 jmp loop

success:
 mov rdi,120
 mov rax,60
 syscall

fail:
 mov rdi,1
 mov rax,60
 syscall

