; this assembly thing is annoying my ass; DSA soon
default rel

; main data
section .data
    prompt1     db 'Enter first number: ', 0
    prompt2     db 'Enter second number: ', 0
    prompt3     db 'Enter operation (+, -, *, /): ', 0
    resultMsg   db 'Result: %lld', 10, 0
    remainderMsg db 'Remainder: %lld', 10, 0
    formatScanf db '%lld', 0
    formatChar  db ' %c', 0
    invalidMsg  db 'Invalid operation!', 10, 0
    divByZeroMsg db 'Error: Division by zero!', 10, 0

section .bss
    num1        resq    1  ; 64-bit integer
    num2        resq    1  ; 64-bit integer
    operator    resb    1  ; single char
    align       8       ; proper alignment procedure

section .text
    global main
    extern printf
    extern scanf

; program start
main:
    push rbp
    mov rbp, rsp
    sub rsp, 32     ; Shadow space for Win64 calling convention

    ; first prompt, which asks for the first number
    lea rcx, [prompt1]
    call printf
    
    ; acquire the first number
    lea rcx, [formatScanf]
    lea rdx, [num1]
    call scanf

    ; second prompt
    lea rcx, [prompt2]
    call printf
    
    ; acquire the second number
    lea rcx, [formatScanf]
    lea rdx, [num2]
    call scanf

    ; operation prompt
    lea rcx, [prompt3]
    call printf
    
    ; scan for which is selected
    lea rcx, [formatChar]
    lea rdx, [operator]
    call scanf

    ; put in the numbers inside the register lol
    mov rax, [num1]
    mov rbx, [num2]
    movzx rcx, byte [operator]

    ; operator scanner, basically switch case
    cmp cl, '+'
    je add_nums
    cmp cl, '-'
    je sub_nums
    cmpcl, '*'
    je mul_nums
    cmp cl, '/'
    je div_nums
    
    ; if operator is invalid
    lea rcx, [invalidMsg]
    call printf
    jmp exit_prog

; number addition haha its so simple
add_nums:
    add rax, rbx    
    jmp print_result

; number subtraction
sub_nums:
    sub rax, rbx    
    jmp print_result

; number multiplication
mul_nums:
    imul rax, rbx   
    jmp print_result

; the difficult divisionism
div_nums:
    ; first, check if divisor is 0
    test rbx, rbx
    jz div_by_zero
    
    ; original rdx value
    push rdx
    
    ; rdx clearing for divisionism
    xor rdx, rdx
    
    ; performing division
    idiv rbx ; RAX = quotient, RDX = remainder
    
    ; for quotiebnt
    push rdx ; Save remainder
    lea rcx, [resultMsg]
    mov rdx, rax
    call printf
    
    ; prints the remainder set by line 106
    pop rdx         ; Restore remainder
    lea rcx, [remainderMsg]
    call printf
    
    ; original rdx
    pop rdx
    jmp exit_prog

; error for dividing by 0
div_by_zero:
    lea rcx, [divByZeroMsg]
    call printf
    jmp exit_prog

print_result:
    lea rcx, [resultMsg]
    mov rdx, rax    ; result moved to second params
    call printf

exit_prog:
    xor eax, eax    ; close progran=m
    leave
    ret
