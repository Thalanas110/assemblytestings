; Simple Assembly Calculator (Addition and Subtraction)
; NASM syntax for Windows (x64)

default rel

section .data
    prompt1     db 'Enter first number: ', 0
    prompt2     db 'Enter second number: ', 0
    prompt3     db 'Enter operation (+ or -): ', 0
    resultMsg   db 'Result: %lld', 10, 0
    formatScanf db '%lld', 0
    formatChar  db ' %c', 0
    invalidMsg  db 'Invalid operation!', 10, 0

section .bss
    num1        resq    1  ; 64-bit integer
    num2        resq    1  ; 64-bit integer
    operator    resb    1  ; Single character
    align       8       ; Ensure proper alignment

section .text
    global main
    extern printf
    extern scanf

main:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 32     ; Shadow space for Win64 calling convention

    ; Print first prompt and get first number
    lea     rcx, [prompt1]
    call    printf
    
    lea     rcx, [formatScanf]
    lea     rdx, [num1]
    call    scanf

    ; Print second prompt and get second number
    lea     rcx, [prompt2]
    call    printf
    
    lea     rcx, [formatScanf]
    lea     rdx, [num2]
    call    scanf

    ; Print operation prompt and get operator
    lea     rcx, [prompt3]
    call    printf
    
    lea     rcx, [formatChar]
    lea     rdx, [operator]
    call    scanf

    ; Load numbers into registers
    mov     rax, [num1]
    mov     rbx, [num2]
    movzx   rcx, byte [operator]

    ; Check operator and perform calculation
    cmp     cl, '+'
    je      add_nums
    cmp     cl, '-'
    je      sub_nums
    
    ; Invalid operator
    lea     rcx, [invalidMsg]
    call    printf
    jmp     exit_prog

add_nums:
    add     rax, rbx    ; Add numbers
    jmp     print_result

sub_nums:
    sub     rax, rbx    ; Subtract numbers

print_result:
    lea     rcx, [resultMsg]
    mov     rdx, rax    ; Move result to second parameter
    call    printf

exit_prog:
    xor     eax, eax    ; Return 0
    leave
    ret
