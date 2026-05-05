[org 100h] ;Muhammad Zain Khan

mov al, [a]
mul al
mov [result], al

mov ax, 4ch
int 21h

a: db 3
result: db 0