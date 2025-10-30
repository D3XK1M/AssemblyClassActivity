    section .text
        global _start

    _start:
        mov ecx, 15
        mov eax, 0
    _loop:
        add eax, ecx
        inc ecx
        cmp ecx , 25
        jl _loop

        mov eax, 1
        int 0x80
        hlt
