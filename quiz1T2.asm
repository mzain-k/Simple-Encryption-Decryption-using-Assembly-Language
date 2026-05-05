[org 0x100]

mov ax, [var1]
mov bx, [var2]
sub ax, bx

mov ax, 4c00h
int 21h

var1: db 25
var2: db 15