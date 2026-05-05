[org 100h]

    mov ah, 09h
    mov dx, msg_mode
    int 21h

    mov ah, 01h
    int 21h
    sub al, '0'
    mov [mode], al

    mov ah, 09h
    mov dx, newline
    int 21h

    mov ah, 09h
    mov dx, msg_shift
    int 21h

    mov ah, 01h
    int 21h
    sub al, '0'
    mov [shift], al

    mov ah, 09h
    mov dx, newline
    int 21h

    mov ah, 09h
    mov dx, msg_str
    int 21h

    mov ah, 0Ah
    mov dx, buffer
    int 21h

    mov ah, 09h
    mov dx, newline
    int 21h

    mov ah, 09h
    mov dx, msg_result
    int 21h

    mov si, buffer + 2
    mov cl, [buffer + 1]
    mov ch, 0

process_loop:
    cmp cx, 0
    je done

    mov al, [si]

    cmp al, 'A'
    jb skip_char
    cmp al, 'Z'
    ja skip_char

    mov bl, [mode]
    cmp bl, 1
    je do_encrypt

    mov bl, [shift]
    sub al, bl
    cmp al, 'A'
    jae print_char
    add al, 26
    jmp print_char

do_encrypt:
    mov bl, [shift]
    add al, bl
    cmp al, 'Z'
    jbe print_char
    sub al, 26

print_char:
    mov [si], al

skip_char:
    mov dl, [si]
    mov ah, 02h
    int 21h

    inc si
    dec cx
    jmp process_loop

done:
    mov ah, 09h
    mov dx, newline
    int 21h

    mov ax, 4c00h
    int 21h

msg_mode    db 'Mode (1=Enc 2=Dec): $'
msg_shift   db 'Shift (0-9): $'
msg_str     db 'Enter string: $'
msg_result  db 'Result: $'
newline     db 0Dh, 0Ah, '$'
mode        db 0
shift       db 0
buffer      db 100, 0
            times 100 db 0