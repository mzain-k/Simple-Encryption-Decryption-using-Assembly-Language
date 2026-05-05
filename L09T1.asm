[org 100h]

mov al, 10
mov bl, 11

and al, bl

mov al, 10
or al, bl

mov al, 10
xor al, bl

mov ax, 4ch
int 21h