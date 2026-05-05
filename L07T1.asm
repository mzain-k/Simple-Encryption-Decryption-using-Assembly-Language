[org 0x100]
    mov ax, [array]
    mov bx, 2
    mov cx, 6

min_loop:
    cmp [array+bx], ax
    jge skip_update
    mov ax, [array+bx]

skip_update:
    add bx, 2
    loop min_loop

    mov [result], ax
    mov ax, 0x4C00
    int 21h

array: dw 2, 10, 20, 7, 1, 9, 4
result: dw 0