[org 0x100]
    mov cx, 9          ; Run loop 9 times
    mov dl, '9'        ; Start with ASCII character '9'

print_loop:
    mov ah, 02h        ; DOS function to print character in DL
    int 21h            ; Call DOS
    dec dl             ; Move to next character down ('8', '7'...)
    loop print_loop    ; CX = CX - 1, jump if CX != 0

    mov ax, 4ch		; Terminate program 
    int 21h