[org 0x100]

mov ax, [m1]
mov bx, [m2]
add ax, bx

mov ax, 4c00h
int 21h

m1: db 0A
m2: db 05