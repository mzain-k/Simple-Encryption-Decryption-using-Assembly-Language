[org 0x100]

mov ax, [num1]
mov bx, [num2]
add ax, bx

mov ax, 4c00h
int 21h

num1: db 10
num2: db 15