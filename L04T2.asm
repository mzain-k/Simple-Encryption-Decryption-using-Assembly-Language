[org 0x100] ;Muhammad Zain Khan

mov al, [var1]	;For Sign Flag
mov bl, [var2]
sub bl, al


mov ax, 4c00h
int 21h

var1: db 20	;Variables Assignment
var2: db 10