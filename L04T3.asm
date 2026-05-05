[org 0x100] ;Muhammad Zain Khan

mov al, [var1]	;For Multiplication
mov bl, [var2]
mul bl


mov ax, 4c00h
int 21h

var1: db 150	;Variables Assignment
var2: db 100