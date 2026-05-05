[org 0x100] ;Muhammad Zain Khan

mov al, [var1]	;For Carry Flag
mov bl, [var2]
add al, bl


mov ax, 4c00h
int 21h

var1: db 250	;Variables Assignment
var2: db 10