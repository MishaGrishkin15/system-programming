section .data
    text db "hello, world!", 0xA
    len  equ $ - text

section .text
    global main

main:
    mov rsi, text      ; 
    mov rcx, len       ; 

    dec rcx            ; 

print_rev:
    mov al, [rsi + rcx]   ; 
    mov rdi, 1            ; 
    mov rax, 1            ; 
    mov rdx, 1            ; 
    lea rsi2, [rsi + rcx] ; 
    mov rsi, rsi2
    syscall

    dec rcx
    cmp rcx, -1
    jne print_rev

    ; exit(0)
    mov rax, 60
    xor rdi, rdi
    syscall