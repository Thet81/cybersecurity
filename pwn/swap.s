.intel_syntax noprefix

.global start

start:
 mov r8,6
 mov r9,2

 mov r10,r8
 mov r8,r9
 mov r9,rcx

 mov rax,60
 syscall