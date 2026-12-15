section .data
    byte_value      db  0x2A
    word_value      dw  0x1234
    dword_value     dd  0x12345678
    qword_value     dq  0x1122334455667788

    first_number    dq  125
    second_number   dq  8
    signed_number   dq  -37

    MULTIPLIER      equ 3

section .bss
    saved_byte      resq 1
    saved_word      resq 1
    saved_dword     resq 1
    saved_qword     resq 1
    saved_first     resq 1
    saved_second    resq 1

    sum_result      resq 1
    diff_result     resq 1
    prod_result     resq 1
    quot_result     resq 1
    rem_result      resq 1
    signed_sum_res  resq 1

section .text
    global main

main:
    movzx   rax, byte [byte_value]
    movzx   rbx, word [word_value]
    mov     ecx, dword [dword_value]
    mov     rdx, qword [qword_value]
    mov     r8,  qword [first_number]
    mov     r9,  qword [second_number]

    mov     qword [saved_byte],   rax
    mov     qword [saved_word],   rbx
    mov     qword [saved_dword],  rcx
    mov     qword [saved_qword],  rdx
    mov     qword [saved_first],  r8
    mov     qword [saved_second], r9

    mov     rax, qword [first_number]
    add     rax, qword [second_number]
    mov     qword [sum_result], rax

    mov     rax, qword [first_number]
    sub     rax, qword [second_number]
    mov     qword [diff_result], rax

    mov     rax, qword [first_number]
    imul    rax, qword [second_number]
    mov     qword [prod_result], rax

    xor     rdx, rdx
    mov     rax, qword [first_number]
    div     qword [second_number]
    mov     qword [quot_result], rax
    mov     qword [rem_result],  rdx

    mov     rax, qword [signed_number]
    add     rax, qword [second_number]
    mov     qword [signed_sum_res], rax

    xor     eax, eax
    ret