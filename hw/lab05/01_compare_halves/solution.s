.intel_syntax noprefix
.text
.global main
main:
    sub rsp, 8
    call readi64

    xor edi, edi
    xor ecx, ecx
    cmp eax, edx
    seta dil
    setb cl
    sub edi, ecx

    call writei32
    call nl
    xor eax, eax
    add rsp, 8
    ret

.section .note.GNU-stack,"",@progbits
