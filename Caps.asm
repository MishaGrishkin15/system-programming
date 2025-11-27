section .data
    text db "hello, world!", 0xA
    len  equ $ - text

section .text
    global main

main:
    mov rbx, text
    mov rcx, len

loop:
    cmp rcx, 0
    je print

    mov al, [rbx]
    cmp al, 'a'
    jb skip
    cmp al, 'z'
    ja skip
    sub al, 32
    mov [rbx], al

skip:
    inc rbx
    dec rcx
    jmp loop

print:
    mov rax, 1
    mov rdi, 1
    mov rsi, text
    mov rdx, len
    syscall

    mov rax, 60
    mov rdi, rdi
    syscall