; Everything that comes after a semicolon (;) is a comment
%include "debug.mac"

C2 equ 2
C3 equ 3
C4 equ 4
C5 equ 5
C6 equ 6
C7 equ 7
C8 equ 8
C9 equ 9
C10 equ 10
CJ equ 11
CQ equ 12
CK equ 13
CA equ 14

TRUE equ 1
FALSE equ 0

section .text

; You should implement functions in the .text section

; the global directive makes a function visible to the test files
global value_of_card
value_of_card:
    ; This function takes as parameter a number representing a card
    ; The function should return the numerical value of the passed-in card
    mov    rax,    rdi
    
    cmp    rdi,    CA
    je .equal_14
    
    cmp    rdi,    C10
    ja .bigger

.end:
    ret

.bigger:
    mov    rax,    10
    jmp    .end    
.equal_14:
    mov    rax,    1
    jmp    .end    

global higher_card
higher_card:
    ; This function takes as parameters two numbers each representing a card
    ; The function should return which card has the higher value
    ; If both have the same value, both should be returned
    ; If one is higher, the second one should be 0
    ; keep original parameters
    mov    r11,    rdi
    mov    r12,    rsi
    
    call    value_of_card
    mov    rcx,    rax
    mov    rdi,    rsi
    call    value_of_card

    mov    rdx,    0
    cmp    rcx,    rax
    je    .equal
    ja    .first_bigger
    jb    .second_bigger

.end:
    ret
    
.equal:
    mov    rax,    r11
    mov    rdx,    r12
    jmp .end    
.first_bigger:
    mov    rax,    r11
    jmp    .end
.second_bigger:
    mov    rax,    r12
    jmp    .end

global value_of_ace
value_of_ace:
    ; This function takes as parameters two numbers each representing a card
    ; The function should return the value of an upcoming ace
    add    rdi,    rsi
    cmp    rdi,    C10
    jg    .bigger
    mov    rax,    11
.end:
    ret
.bigger:
    mov    rax,    1
    jmp .end

global is_blackjack
is_blackjack:
    ; This function takes as parameters two numbers each representing a card
    ; The function should return TRUE if the two cards form a blackjack, and FALSE otherwise
    mov    rcx,    24
    mov    rdx,    28
    mov    r11,    CA
    mov    r10,    rdi
    add    r10,    rsi
    cmp    r10,    rdx
    je .a_a
    


    cmp    r11,    rdi
    je    .check
    cmp    r11,    rsi
    je    .check
    mov    rax,    FALSE
    ret

.check:
    add    rdi,    rsi
    cmp    rdx,    rdi
    cmp    rdi,    rcx
    jae .backjack
    mov rax,    FALSE
    jmp    .end

.end:
    ret
.backjack:
        mov rax,    TRUE
        jmp .end
.a_a:
        mov rax, FALSE
        jmp .end

global can_split_pairs
can_split_pairs:
    ; This function takes as parameters two numbers each representing a card
    ; The function should return TRUE if the two cards can be split into two pairs, and FALSE otherwise
    call value_of_card
    mov    r10, rax
    mov     rdi, rsi
    call value_of_card
    cmp    r10, rax
    je    .can_split
    mov    rax, FALSE
    ret

.can_split:
    mov rax, TRUE
    ret

global can_double_down
can_double_down:
    push rsi              ; save second card
    call value_of_card    ; rax = points of first card

    mov rdi, [rsp]        ; second card becomes the argument
    mov [rsp], rax        ; save first points in the same stack slot
    call value_of_card    ; rax = points of second card

    pop rdx               ; rdx = first points (stack is clean again)
    add rax, rdx          ; rax = total points

    cmp rax, 9
    jl .cannot_double     ; total < 9
    cmp rax, 11
    jg .cannot_double     ; total > 11

    mov rax, TRUE
    ret

.cannot_double:
    mov rax, FALSE
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
