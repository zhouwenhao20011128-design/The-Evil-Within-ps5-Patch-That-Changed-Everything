.intel_syntax noprefix
.text
.global bloodpool_lexer
bloodpool_lexer:
    # RSI is the declaration loader's writable text copy, EDX its length.
    # RCX names the source. The original lexer's arguments remain intact.
    pushfq
    push rax
    push r8
    push r9
    push r10
    cmp edx, 1715
    jne .Lparse
    test rsi, rsi
    je .Lparse
    movabs rax, 0x7465636166727573
    cmp [rsi+748], rax
    jne .Lparse
    movabs rax, 0xcbf29ce484222325
    movabs r10, 0x100000001b3
    xor r8d, r8d
.Lhash:
    movzx r9d, byte ptr [rsi+r8]
    xor rax, r9
    imul rax, r10
    inc r8d
    cmp r8d, edx
    jb .Lhash
    movabs r9, 0xd501143b575c9c9d
    cmp rax, r9
    jne .Lparse
    # Blank the second, conflicting directive. Keep the first BloodPool
    # value and preserve every other byte, the newline, and the buffer size.
    movabs rax, 0x2020202020202020
    mov [rsi+748], rax
    mov [rsi+756], rax
    mov [rsi+764], rax
    mov [rsi+772], al
.Lparse:
    pop r10
    pop r9
    pop r8
    pop rax
    popfq
    jmp native_decl_lexer
