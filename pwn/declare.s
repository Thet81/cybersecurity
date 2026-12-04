
.intel_syntax noprefix

.section .data
    .equ EXIT_SUCCESS,0
    .equ SYS_EXIT,60
    bVar1: .byte 17
    bVar2: .byte 20
    bResult: .byte 0

.section .text
.global _start

_start:
 mov al,byte ptr[bVar1]
 add al,byte ptr[bVar2]
 mov byte ptr [bResult],al

 movzx rdi,al
 mov rax,SYS_EXIT
 syscall