[org 100h]
    mov ax, [num1]
    mov bx, [num2]
    cmp ax, bx
    je values_equal
    jg first_greater

    ;If we reach here, num2 is greater
    mov word [result], 2 
    jmp end

first_greater:
    mov word [result], 1
    jmp end

values_equal:
    mov word [result], 0

end:
    mov ax, 0x4C00
    int 21h

num1: dw 15 
num2: dw 9
result: dw 0 