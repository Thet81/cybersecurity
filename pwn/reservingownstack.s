.intel_syntax noprefix

.global solve

solve:
 sub rsp,256 # reserve 256 bytes on the stack
 mov rcx,0 # initialize rcx to zero

clear_loop:
 mov byte ptr [rsp+rcx],0 # clear byte at offset rcx
 inc rcx # increment the counter (rcx)
 cmp rcx,256 # check if we cleared all 256 bytes
 jl clear_loop # if not do the clear_loop again

 add rsp,256 # Deallocate the stack frame
 ret