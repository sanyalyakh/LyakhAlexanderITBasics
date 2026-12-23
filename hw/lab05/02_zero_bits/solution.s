.intel_syntax noprefix
.text
.global main
main:
    sub rsp, 8
    call readi64

    mov ecx, 64
    xor edi, edi
.Lbit:
    test al, 1
    jnz .Lnext
    inc edi
.Lnext:
    shr rax, 1
    dec ecx
    jnz .Lbit

    call writei32
    call nl
    xor eax, eax
    add rsp, 8
    ret

.section .note.GNU-stack,"",@progbits
