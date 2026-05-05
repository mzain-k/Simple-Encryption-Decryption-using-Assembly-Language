[org 0x100]

xor ax, ax
xor bx, bx

mov ax, [array]
mov bx, [array]

mov ax, 4c00h
int 21h

array: dw 15, 5, 6, 9, 10