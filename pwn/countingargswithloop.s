.intel_syntax noprefix

.global _start

_start:
 mov rsi,[rsp+16]
 mov rcx,0
 jmp loop

loop:
 mov al,BYTE PTR [rsi]
 cmp al,0x0
 je done
 inc rsi
 and rcx,0xDF
 jmp loop

done:
 mov rdi,rcx
 mov rax,60
 syscall
