.intel_syntax noprefix
.text
.global room_start, room_fallback, room_code_end
# r30 camera predicate, unchanged. With r15 enabled: FXAA inside, SMAA outside.
# EDI holds the pending AA flags; bit 13 is the inverse FXAA disable bit.
room_start:
    pushfq
    push rax
    sub rsp,24
    movdqu [rsp],xmm0
    stmxcsr [rsp+16]
    movzx ecx,cl
    test ecx,ecx
    jz room_done
    mov rax,[r14+0x601bb10]
    test rax,rax
    jz room_done
    movsd xmm0,[rax+0x2c8]
    ucomisd xmm0,[rip+xmin]
    jb room_done
    ucomisd xmm0,[rip+xmax]
    ja room_done
    movsd xmm0,[rax+0x2d0]
    ucomisd xmm0,[rip+ymin]
    jb room_done
    ucomisd xmm0,[rip+ymax]
    ja room_done
    movsd xmm0,[rax+0x2d8]
    ucomisd xmm0,[rip+zmin]
    jb room_done
    ucomisd xmm0,[rip+zmax]
    ja room_done
room_fallback:
    xor ecx,ecx
    and edi,0xffffdfff
room_done:
    ldmxcsr [rsp+16]
    movdqu xmm0,[rsp]
    lea rsp,[rsp+24]
    pop rax
    popfq
    shl ecx,16
    ret
room_code_end:
xmin: .double -49600.0
xmax: .double -47300.0
ymin: .double 56800.0
ymax: .double 59200.0
zmin: .double -400.0
zmax: .double 360.0
