.data
    result: .quad 0

.text
.global _start
_start:
    mov rcx, 25
    xor rax, rax

loop_start:
    add rax, rcx
    dec rcx
    cmp rcx, 14
    jg loop_start        # Jump if greater than 14

    mov [result], rax    # Store result in memory
    
    # Exit program
    mov rax, 60          # syscall: exit
    xor rdi, rdi         # status: 0
    syscall
