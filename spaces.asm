section .data
    text db "Hello world! How are you?  ", 0xA
    len  equ $ - text

    msg db "Spaces: ", 0xA

section .text
    global main

main:
    mov rsi, text
    mov rcx, len
    xor rbx, rbx

count_loop:
    cmp rcx, 0
    je print_result

    mov al, [rsi]
    cmp al, ' '
    jne no_space
    inc rbx

no_space:
    inc rsi
    dec rcx
    jmp count_loop

print_result:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, 9
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, rsp
    push rbx
    mov rdx, 1
    syscall
    add rsp, 8

    mov rax, 60
    xor rdi, rdi
    syscall