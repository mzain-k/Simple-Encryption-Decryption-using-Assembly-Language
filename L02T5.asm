[org 0x100]


mov al, [x]
mov bl, [y]
sub al, bl

add al, 30h
mov dl, al
mov ah, 02h
int 21h

mov ax, 4c00h
int 21h

x: db 4
y: db 2