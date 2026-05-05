[org 0x100]

xor ax, ax
xor bx, bx

mov al, [array + 2]
mov bl, [array + 3]

sub al, bl

mov [result], al

mov ax, 4c00h
int 21h

array: db 5, 10, 15, 20
result: dw 0