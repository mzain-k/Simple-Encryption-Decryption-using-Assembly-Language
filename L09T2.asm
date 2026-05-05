[org 100h]

mov ax, 10

test ax, 1
jz even

mov bx, 0
jmp done

even:
mov bx, 1

done:
mov ax, 4ch
int 21h
