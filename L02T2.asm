[org 0x100]


mov al, [num]
add al, 30h
mov dl, al
mov ah, 02h
int 21h

mov ax, 4c00h
int 21h

num: db 3