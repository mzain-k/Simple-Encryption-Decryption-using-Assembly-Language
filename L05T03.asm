[org 0x100]

mov bx, values

mov al, [bx]
mov ah, [bx+1]

add al, ah

mov [total], al

mov ax, 4c00h
int 21h

values: db 5, 10, 15, 20
total:  db 0