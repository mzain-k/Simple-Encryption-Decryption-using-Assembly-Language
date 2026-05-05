[org 0x100]
    mov cx, 4          ; Counter for 4 iterations
    mov al, 0          ; Clear AL to store the sum
    mov bl, [num]      ; Load the value of 'num' into BL

add_loop:
    add al, bl         ; AL = AL + BL
    loop add_loop

    mov ax, 0x4C00
    int 21h

num: db 5              ; Memory variable (Value = 5)