[org 100h]

mov ax, 25
mov bx, ax

mul bx

and ax, 1

cmp ax, 0
jz zero

mov cl, 0
jmp end

zero:
mov cl, 1

end:
mov ax, 4ch
int 21h
