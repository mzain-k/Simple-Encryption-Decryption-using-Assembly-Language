[org 100h]
    mov bx, 0
    mov cx, 6
    mov dx, 0

even_loop:
    mov ax, [array+bx]
    test ax, 1		; Check the 0th bit (0=even, 1=odd)
    jnz skip_inc
    inc dx

skip_inc:
    add bx, 2
    loop even_loop

    mov [result], dx
    mov ax, 4ch
    int 21h

array: dw 3, 6, 8, 5, 10, 7
result: dw 0