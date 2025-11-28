extern printf

section .data
    ; Матрица A (3×3)
    A dd 1, 2, 3
      dd 4, 5, 6
      dd 7, 8, 9

    ; Матрица B (3×3)
    B dd 9, 8, 7
      dd 6, 5, 4
      dd 3, 2, 1

    fmt db "%d %d %d", 10, 0     ; формат вывода строки

section .bss
    C resd 9

section .text
    global main

main:
    ; ===== Сложение матриц =====
    mov rsi, A
    mov rdi, B
    mov rbx, C
    mov rcx, 9

add_loop:
    mov eax, [rsi]
    add eax, [rdi]
    mov [rbx], eax

    add rsi, 4
    add rdi, 4
    add rbx, 4

    loop add_loop

    ; ===== Вывод строки 1 =====
    mov rdi, fmt             ; формат
    mov rsi, [C]             ; первый элемент
    mov rdx, [C+4]           ; второй
    mov rcx, [C+8]           ; третий
    xor rax, rax
    call printf

    ; ===== Вывод строки 2 =====
    mov rdi, fmt
    mov rsi, [C+12]
    mov rdx, [C+16]
    mov rcx, [C+20]
    xor rax, rax
    call printf

    ; ===== Вывод строки 3 =====
    mov rdi, fmt
    mov rsi, [C+24]
    mov rdx, [C+28]
    mov rcx, [C+32]
    xor rax, rax
    call printf

    ; выход
    xor rax, rax
    ret