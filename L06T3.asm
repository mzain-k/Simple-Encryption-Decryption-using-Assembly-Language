[org 100h]

mov cx, 5
mov si, array

array_loop:
	mov al, [si]
	inc si
	loop array_loop

mov ax, 4ch
int 21h

array: db 2, 3, 5, 6, 8