[org 0x100]

xor ax, ax
xor bx, bx

mov al, [array]
mov bl, [array + 1]

add al, bl

mov [sum], al

mov ax, 4c00h
int 21h

array: db 5, 10, 15, 20
sum: dw 0