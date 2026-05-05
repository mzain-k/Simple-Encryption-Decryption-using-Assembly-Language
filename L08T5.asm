[org 100h] ;Muhammad Zain Khan

mov al, [a]	;For Multiplication
mul al
mov bl, al
mov al, [b]
mul al
add al, bl
mov [result], al

mov ax, 4ch
int 21h

a: db 3
b: db 2
result: db 0