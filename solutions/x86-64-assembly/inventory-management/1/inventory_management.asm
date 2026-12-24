; Everything that comes after a semicolon (;) is a comment
%include "debug.mac"
default rel

WEIGHT_OF_EMPTY_BOX equ 500
TRUCK_HEIGHT equ 300
PAY_PER_BOX equ 5
PAY_PER_TRUCK_TRIP equ 220

section .text

; You should implement functions in the .text section
; A skeleton is provided for the first function

; the global directive makes a function visible to the test files
global get_box_weight
get_box_weight:
    ; This function takes the following parameters:
    ; - The number of items for the first product in the box, as a 16-bit non-negative integer
    ; - The weight of each item of the first product, in grams, as a 16-bit non-negative integer
    ; - The number of items for the second product in the box, as a 16-bit non-negative integer
    ; - The weight of each item of the second product, in grams, as a 16-bit non-negative integer
    ; The function must return the total weight of a box, in grams, as a 32-bit non-negative integer
    movzx    eax,    di
    movzx    r8d,    si
    movzx    r9d,    dx
    mul    r8d
    mov    r8d,    eax

    mov    eax,    r9d
    movzx    ecx,    cx
    mul    ecx
    mov    r9d,    eax
    
    mov    eax,    0
    add    eax,    r8d
    add    eax,    r9d
    add    eax,    WEIGHT_OF_EMPTY_BOX
    ret

global max_number_of_boxes
max_number_of_boxes:
    ; TODO: define the 'max_number_of_boxes' function
    ; This function takes the following parameter:
    ; - The height of the box, in centimeters, as a 8-bit non-negative integer
    ; The function must return how many boxes can be stacked vertically, as a 8-bit non-negative integer
    mov    eax,    TRUCK_HEIGHT
    div    dil
    ret

global items_to_be_moved
items_to_be_moved:
    ; TODO: define the 'items_to_be_moved' function
    ; This function takes the following parameters:
    ; - The number of items still unaccounted for a product, as a 32-bit non-negative integer
    ; - The number of items for the product in a box, as a 32-bit non-negative integer
    ; The function must return how many items remain to be moved, after counting those in the box, as a 32-bit integer
    mov    eax,    edi
    sub    eax,    esi
    ret

global calculate_payment
calculate_payment:
    ; TODO: define the 'calculate_payment' function
    ; This function takes the following parameters:
    ; - The upfront payment, as a 64-bit non-negative integer
    ; - The total number of boxes moved, as a 32-bit non-negative integer
    ; - The number of truck trips made, as a 32-bit non-negative integer
    ; - The number of lost items, as a 32-bit non-negative integer
    ; - The value of each lost item, as a 64-bit non-negative integer
    ; - The number of other workers to split the payment/debt with you, as a 8-bit positive integer
    ; The function must return how much you should be paid, or pay, at the end, as a 64-bit integer (possibly negative)
    ; Remember that you get your share and also the remainder of the division
    ; rdi upfront, esi boxes, edx trips, ecx broken_items, r8 item_value, r9b other works

    ; boxes * PAY_PER_BOX
    movzx    rsi,    esi
    imul    rsi,    PAY_PER_BOX
    mov    r11,    rsi

    ; trips * PAY_PER_TRUCK_TRIP
    movzx    rdx,    edx
    imul    rdx,    PAY_PER_TRUCK_TRIP
    mov    r12,    rdx

    ; substract upfront
    mov    r13,    0
    add    r13,    r11
    add    r13,    r12
    sub    r13,    rdi

    ; broken_items * item_value
    movzx    rcx,    ecx
    mov    r14,    r8
    imul   r14,    rcx 

    sub    r13,    r14

    ; divid income
    mov    rdx,    0
    movzx    r9,    r9b
    inc    r9
    mov    rax,    r13
    cqo
    idiv   r9
    add    rax,    rdx
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
