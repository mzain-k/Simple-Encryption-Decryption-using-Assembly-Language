[org 100h]

mov cx, 5
mov al, 0
mov si, array

array_sum:
	add al, [si]
	inc si
	loop array_sum

mov [sum], al

mov ax, 4ch
int 21h

array: db 1, 2, 3, 4, 5
sum db 0