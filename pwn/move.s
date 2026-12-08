.intel_syntax noprefix

.global _start

_start:
    lea rsp,[mem]
    lea rsi,[mem]

mov rax, 0x375a02ffc0d713
mov [rsi],rax

add rsi,8
mov rax, 0x081cc7258d50c28b
mov [rsi], rax

.data 

mem: .skip 1024, 0xff