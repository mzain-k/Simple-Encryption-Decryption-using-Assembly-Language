[org 100h] ;Muhammad Zain Khan

mov al, [a]	;For Multiplication
mov bl, [b]
add al, bl
mov cl, al

mov ax, 4ch
int 21h

a: db 5
b: db 3
c: db 0