[org 100h]  ;Muhammad Zain Khan

mov cx, 5
mov al, 0

loop_add:
    add [sum], al
    inc al
    loop loop_add 

mov ax, 4ch
int 21h

sum db 0