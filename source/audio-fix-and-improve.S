.intel_syntax noprefix
# Bounded startup experiment for main cutscene tracks and short player effects.
# Fresh streamed effect assets also request native initial cache prefetch.
.text
.global grace_play,grace_clock
grace_play:
    push rbx
    call native_control
    push rax
    push rcx
    mov r11,[rsp+24]
    call paired_lifecycle
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Lplay_done
    inc dword ptr [r10+12]
    call .Lslot
    mov dword ptr [rdi+28],0
    lea rcx,[rip+play_return]
    cmp [rsp+24],rcx
    jne .Lplay_unlock
    test eax,eax
    jne .Lplay_unlock
    cmp dword ptr [r10+8],0
    je .Lplay_unlock
    mov r9,[rbx+0xa0]
    test r9,r9
    jz .Lplay_unlock
    mov rsi,[r9+8]
    test rsi,rsi
    jz .Lplay_unlock
    call grace_scope
    test ecx,ecx
    jz .Lplay_unlock
    call .Lslot
    mov [rdi+28],ecx
    mov [rdi],rbx
    mov [rdi+8],r9
    mov rdx,[rbx+0xe8]
    mov [rdi+16],rdx
    mov edx,[r10]
    mov [rdi+24],edx
.Lplay_unlock:
    lock btr dword ptr [r10+4],0
.Lplay_done:
    pop rcx
    pop rax
    pop rbx
    ret

.text
.Lslot:
    mov rdi,rbx
    shr rdi,3
    and edi,63
    shl edi,5
    lea rdi,[r10+rdi+64]
    ret

.text
.global legacy_scope
legacy_scope:
    # Byte comparisons stop on the first mismatch, including short names.
    # '?' matches only 1..3. Both patterns include their terminating NUL.
    mov r11,rsi
    lea rdi,[rip+grace_names]
    mov r8d,6
.Lpattern:
    mov rsi,r11
    mov ecx,45
.Lchar:
    mov dh,[rdi]
    cmp dh,42
    je .Leffect_scope
    mov dl,[rsi]
    inc rsi
    inc rdi
    cmp dh,63
    jne .Lexact
    sub dl,49
    cmp dl,2
    jbe .Lnext
    jmp .Lmismatch
.Lexact:
    cmp dl,dh
    jne .Lmismatch
.Lnext:
    loop .Lchar
    inc ecx
    ret
.Leffect_scope:
    mov ecx,2
    ret
.Lmismatch:
    lea rdi,[rdi+rcx-1]
    dec r8d
    jnz .Lpattern
    xor ecx,ecx
    ret

.text
.global grace_flags
grace_flags:
    push rsi
    call native_flags
    pop rsi
    test eax,eax
    jne .Lflags_done
    # Do not change pool maintenance or configuration predicates.
    mov rdx,[rbp+8]
    lea rcx,[rip+ended_return]
    cmp rdx,rcx
    je .Lcaller_ok
    lea rcx,[rip+priority_return]
    cmp rdx,rcx
    je .Lcaller_ok
    lea rcx,[rip+update_return]
    cmp rdx,rcx
    jne .Lflags_done
.Lcaller_ok:
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Lflags_done
    # CALL needs 16-byte alignment; native RAX is untouched by this helper.
    sub rsp,8
    call .Lslot
    add rsp,8
    cmp [rdi],rbx
    jne .Lflags_unlock
    mov rdx,[rbx+0xa0]
    cmp [rdi+8],rdx
    jne .Lflags_unlock
    mov rdx,[rbx+0xe8]
    cmp [rdi+16],rdx
    jne .Lflags_unlock
    cmp dword ptr [rsi],1
    jne .Ldisarm
    cmp dword ptr [rdi+28],0
    je .Lflags_unlock
    mov edx,[r10]
    sub edx,[rdi+24]
    cmp edx,250
    jae .Ldisarm
    cmp byte ptr [rbx+0x141],0
    jne .Ldisarm
    cmp dword ptr [rdi+28],2
    je .Leffect_gate
    cmp byte ptr [rbx+0x142],1
    jne .Ldisarm
    cmp byte ptr [rbx+0x139],1
    jne .Ldisarm
    cmp dword ptr [rbx+0x13c],0
    jle .Ldisarm
    mov edx,[rbx+0xf0]
    cmp edx,[rbx+0x134]
    jae .Ldisarm
 .Lsequence:
    mov rdx,[rbx+0x100]
    dec rdx
    cmp rdx,2
    ja .Ldisarm
    # Change only the caller's local query result. Backend state is untouched.
    jmp progress_gate
 .Leffect_gate:
    cmp byte ptr [rbx+0x74],0
    jne .Ldisarm
    mov rdx,[rbx+0xa0]
    mov ecx,[rdx+0x60]
    dec ecx
    cmp ecx,131071
    ja .Ldisarm
    cmp byte ptr [rbx+0x142],1
    je .Leffect_stream
    cmp dword ptr [rdx+0xcc],1
    jne .Ldisarm
    cmp qword ptr [rdx+0x68],0
    je .Ldisarm
    jmp .Lsequence
 .Leffect_stream:
    cmp byte ptr [rbx+0x139],1
    je .Lsequence
.Ldisarm:
    mov dword ptr [rdi+28],0
.Lflags_unlock:
    lock btr dword ptr [r10+4],0
.Lflags_done:
    ret

.text
grace_clock:
    push rcx
    call native_clock
    pop rcx
    mov [rip+grace_data],eax
    mov dword ptr [rip+grace_data+8],1
    ret

.text
.global effects_prefetch
effects_prefetch:
    # Replaces the original MOV at 70b727. Caller-saved registers are dead
    # on every continuation; keep the original state write for every sample.
    mov ecx,[rax+0xcc]
    mov dword ptr [rax+0xcc],2
    test ecx,ecx
    jne .Lprefetch_done
    cmp qword ptr [rax+0x68],0
    jne .Lprefetch_done
    cmp qword ptr [rax+0x70],0
    je .Lprefetch_done
    mov ecx,[rax+0x60]
    dec ecx
    cmp ecx,131071
    ja .Lprefetch_done
    mov rsi,[rax+8]
    test rsi,rsi
    je .Lprefetch_done
    push rax
    call prefetch_scope
    pop rdi
    cmp ecx,2
    jne .Lprefetch_done
    jmp ready_prefetch
.Lprefetch_done:
    ret

.intel_syntax noprefix
# Research-only hook: virtual emulator address, NOT an installable game cave.
# Successful first STREAM submission can reanchor an already armed r02 effect.
# Native control executes once; no replay, reset, retry, or backend flag write.
.text
.global first_data_submit
first_data_submit:
    push rbx
    mov rbx,r13
    call paired_control
    push rax
    push rcx
    test eax,eax
    jne .Ldone
    cmp qword ptr [rbx+0x100],1
    jne .Ldone
    cmp byte ptr [rbx+0x142],1
    jne .Ldone
    cmp byte ptr [rbx+0x139],1
    jne .Ldone
    cmp byte ptr [rbx+0x74],0
    jne .Ldone
    cmp byte ptr [rbx+0x141],0
    jne .Ldone
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Ldone
    cmp dword ptr [r10+8],0
    je .Lunlock
    call .Lslot
    cmp dword ptr [rdi+28],2
    jne .Lunlock
    cmp [rdi],rbx
    jne .Lunlock
    mov rdx,[rbx+0xa0]
    cmp [rdi+8],rdx
    jne .Lunlock
    test rdx,rdx
    jz .Lunlock
    mov ecx,[rdx+0x60]
    dec ecx
    cmp ecx,131071
    ja .Lunlock
    mov rdx,[rbx+0xe8]
    cmp [rdi+16],rdx
    jne .Lunlock
    mov edx,[r10]
    mov [rdi+24],edx
    inc dword ptr [r10+12]
.Lunlock:
    lock btr dword ptr [r10+4],0
.Ldone:
    pop rcx
    pop rax
    pop rbx
    ret

.intel_syntax noprefix
.text
.global progress_gate
# Entered ONLY after the r02 caller, identity, time, and data gates pass.
# Original flags query succeeded with exactly 1. Its return value is zero.
# Enter with the table lock held; release before NGS. Emulator-only research.
progress_gate:
    push r12
    push r13
    push r14
    push r15
    sub rsp,72
    mov r12,rsi
    mov r13,rdi
    mov r14,[rdi+24]
    mov rax,[rdi+8]
    mov [rsp+48],rax
    mov rax,[rdi+16]
    mov [rsp+56],rax
    mov eax,[r10+12]
    mov [rsp+64],eax
    lock btr dword ptr [r10+4],0
    # Fully initialize the 48-byte state; no vector instructions needed.
    xor eax,eax
    mov [rsp],rax
    mov [rsp+8],rax
    mov [rsp+16],rax
    mov [rsp+24],rax
    mov [rsp+32],rax
    mov [rsp+40],rax
    mov rdi,[rbx+0xe8]
    mov rsi,rsp
    mov edx,48
    call native_state
    mov r15d,eax
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Lprogress_done
    # A stop/reset/play on ANY voice invalidates this unlocked observation.
    mov eax,[rsp+64]
    cmp eax,[r10+12]
    jne .Lprogress_unlock
    cmp [r13],rbx
    jne .Lprogress_unlock
    mov rax,[rsp+48]
    cmp [r13+8],rax
    jne .Lprogress_unlock
    cmp [rbx+0xa0],rax
    jne .Lprogress_unlock
    mov rax,[rsp+56]
    cmp [r13+16],rax
    jne .Lprogress_unlock
    cmp [rbx+0xe8],rax
    jne .Lprogress_unlock
    cmp [r13+24],r14
    jne .Lprogress_unlock
    test r15d,r15d
    jne .Lprogress_disarm
    mov eax,[r10]
    sub eax,r14d
    cmp eax,250
    jae .Lprogress_disarm
    cmp byte ptr [rbx+0x141],0
    jne .Lprogress_disarm
    mov eax,[rsp]
    cmp eax,3
    je .Lprogress_now_active
    cmp eax,1
    jne .Lprogress_disarm
    mov rax,[rsp+16]
    or rax,[rsp+24]
    jne .Lprogress_disarm
    # Still bounded. Zero counters are a candidate condition, not proof that
    # Sony retains nonzero counters after every natural end or reset.
    mov dword ptr [r12],3
    jmp .Lprogress_unlock
.Lprogress_now_active:
    mov dword ptr [r12],3
.Lprogress_disarm:
    mov dword ptr [r13+28],0
.Lprogress_unlock:
    lock btr dword ptr [r10+4],0
.Lprogress_done:
    xor eax,eax
    add rsp,72
    pop r15
    pop r14
    pop r13
    pop r12
    ret

.intel_syntax noprefix
.text
.global paired_lifecycle,paired_begin_feed,paired_control,paired_configure_control
# Metadata only: called AFTER native stop/reset/final PLAY returns.
# RBX = voice, R11 = native call return PC, EAX = native result.
# Same nonblocking table lock as the existing startup guard; no native calls
# while held. A missed lifecycle update invalidates all pairing tokens.
paired_lifecycle:
    lea r10,[rip+pair_reset_return]
    cmp r11,r10
    je .Lpair_cancel
    lea r10,[rip+pair_stop_return]
    cmp r11,r10
    je .Lpair_cancel
    lea r10,[rip+pair_pause_return]
    cmp r11,r10
    je .Lpair_cancel
    lea r10,[rip+pair_resume_return]
    cmp r11,r10
    je .Lpair_cancel
    lea r10,[rip+pair_configure_return]
    cmp r11,r10
    je .Lpair_cancel
    lea r10,[rip+pair_release_return]
    cmp r11,r10
    je .Lpair_cancel
    lea r10,[rip+play_return]
    cmp r11,r10
    jne .Llife_return
    test eax,eax
    je .Llife_return
.Lpair_cancel:
.Llife_lock:
    push rax
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Llife_missed
    mov rdi,rbx
    shr rdi,3
    and edi,63
    shl edi,5
    lea r11,[rip+pair_slots]
    add rdi,r11
    cmp [rdi],rbx
    jne .Llife_unlock
    mov dword ptr [rdi+24],0
.Llife_unlock:
    lock btr dword ptr [r10+4],0
    pop rax
    ret
.Llife_missed:
    lock inc dword ptr [r10+16]
    pop rax
.Llife_return:
    ret

# The configure/release function keeps its voice in R15, unlike the start,
# stop and pause functions. Invalidate an old pending start on either branch.
paired_configure_control:
    push rbx
    mov rbx,r15
    call native_control
    push rax
    push rcx
    mov r11,[rsp+24]
    call paired_lifecycle
    pop rcx
    pop rax
    pop rbx
    ret

# Called only from 6fcb6f, after the original start's format/offset checks.
# Mark this start before its initial feed. Regular update feeds do not rearm.
paired_begin_feed:
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Lbegin_missed
    mov rax,rdi
    shr rax,3
    and eax,63
    shl eax,5
    lea r11,[rip+pair_slots]
    add r11,rax
    mov dword ptr [r11+24],0
    mov rax,[rdi+0xa0]
    test rax,rax
    je .Lbegin_unlock
    mov [r11+8],rax
    mov rax,[rdi+0xe8]
    test rax,rax
    je .Lbegin_unlock
    mov [r11+16],rax
    mov [r11],rdi
    mov eax,[r10+16]
    mov [r11+28],eax
    mov dword ptr [r11+24],1
.Lbegin_unlock:
    lock btr dword ptr [r10+4],0
    jmp native_feed
.Lbegin_missed:
    lock inc dword ptr [r10+16]
    jmp native_feed

# Replace only the native API invocation inside first_data_submit.
# R13 = voice. Preserve native arguments and vector registers on bypass.
# Pair exactly one first stream block with PLAY using the NGS parameter chain.
# Native pointers, byte/sample counts, skips, flags, and userData stay intact.
# This provides one API call, NOT a claim of native transaction atomicity.
paired_control:
    cmp qword ptr [r13+0x100],1
    jne .Lpair_original
    cmp word ptr [r13+0x138],0x0101
    jne .Lpair_original
    cmp byte ptr [r13+0x142],1
    jne .Lpair_original
    cmp byte ptr [r13+0x141],0
    jne .Lpair_original
    cmp byte ptr [r13+0x74],0
    jne .Lpair_original
    cmp [r13+0xe8],rdi
    jne .Lpair_original
    cmp dword ptr [rsi],32
    jne .Lpair_original
    cmp dword ptr [rsi+4],0x10000001
    jne .Lpair_original
    cmp qword ptr [rsi+8],0
    je .Lpair_original
    cmp dword ptr [rsi+16],5
    jne .Lpair_original
    cmp dword ptr [rsi+20],1
    jne .Lpair_original
    mov rax,[rsi+24]
    test rax,rax
    je .Lpair_original
    cmp dword ptr [rax+4],0
    je .Lpair_original
    cmp dword ptr [rax+8],0
    jne .Lpair_original
    lea r10,[rip+grace_data]
    lock bts dword ptr [r10+4],0
    jc .Lpair_original
    mov rax,r13
    shr rax,3
    and eax,63
    shl eax,5
    lea r11,[rip+pair_slots]
    add r11,rax
    cmp dword ptr [r11+24],1
    jne .Lpair_unlock_original
    mov eax,[r10+16]
    cmp [r11+28],eax
    jne .Lpair_unlock_original
    cmp [r11],r13
    jne .Lpair_unlock_original
    mov rax,[r13+0xa0]
    cmp [r11+8],rax
    jne .Lpair_unlock_original
    cmp [r11+16],rdi
    jne .Lpair_unlock_original
    # Consume before submission. Never replay on an ambiguous partial error.
    mov dword ptr [r11+24],2
    lock btr dword ptr [r10+4],0
    sub rsp,56
    mov rax,[rsi]
    mov [rsp],rax
    mov rax,[rsi+8]
    mov [rsp+8],rax
    mov rax,[rsi+16]
    mov [rsp+16],rax
    mov rax,[rsi+24]
    mov [rsp+24],rax
    mov word ptr [rsp+2],32
    mov rax,0x000000060000000c
    mov [rsp+32],rax
    mov qword ptr [rsp+40],0
    mov rsi,rsp
    call native_control
    add rsp,56
    ret
.Lpair_unlock_original:
    lock btr dword ptr [r10+4],0
.Lpair_original:
    jmp native_control

.text
# One original read, followed only on a zero result by bounded startup retries.
# R13 is the enclosing native feed function's voice. No object fields are changed.
ready_read:
    push rbx
    push rbp
    sub rsp,56
    mov rbx,r13
    mov rbp,rdi
    mov [rsp],esi
    mov [rsp+8],rdx
    mov [rsp+16],ecx
    mov [rsp+24],r8
    mov rax,[rbx+0xe8]
    mov [rsp+32],rax
    mov dword ptr [rsp+48],0
    call native_sample_read
    test eax,eax
    jne .Lready_return
    cmp dword ptr [rip+grace_data+8],1
    jne .Lready_return
    mov eax,[rip+grace_data]
    mov [rsp+40],eax
    mov rsi,[rbp+8]
    test rsi,rsi
    je .Lready_zero
    call grace_scope
    test ecx,ecx
    je .Lready_zero
.Lready_again:
    call ready_valid
    test eax,eax
    je .Lready_zero
    cmp dword ptr [rsp+48],2
    jae .Lready_zero
    mov r9d,[rsp+40]
    cmp r9d,[rip+grace_data]
    jne .Lready_zero
    cmp qword ptr [rip+cache_global],0
    je .Lready_zero
    mov ecx,8
    mov rax,[rip+ready_budget]
.Lready_claim:
    mov rdx,rax
    shr rdx,32
    cmp edx,r9d
    je .Lready_same_tick
    test rax,rax
    je .Lready_new_tick
    mov r10d,r9d
    sub r10d,edx
    test r10d,r10d
    jle .Lready_zero
.Lready_new_tick:
    mov edx,r9d
    shl rdx,32
    inc rdx
    jmp .Lready_cas
.Lready_same_tick:
    cmp eax,2
    jae .Lready_zero
    lea rdx,[rax+1]
.Lready_cas:
    lock cmpxchg [rip+ready_budget],rdx
    je .Lready_wait
    dec ecx
    jne .Lready_claim
    jmp .Lready_zero
.Lready_wait:
    inc dword ptr [rsp+48]
    call ready_wake
    mov edi,1
    call native_sleep
    call ready_valid
    test eax,eax
    je .Lready_zero
    mov rdi,rbp
    mov esi,[rsp]
    mov rdx,[rsp+8]
    mov ecx,[rsp+16]
    mov r8,[rsp+24]
    call native_sample_read
    test eax,eax
    je .Lready_again
.Lready_return:
    add rsp,56
    pop rbp
    pop rbx
    ret
.Lready_zero:
    xor eax,eax
    jmp .Lready_return

# Called within ready_read. Stack arguments start 8 bytes above helper RSP.
ready_valid:
    xor eax,eax
    cmp [rbx+0xa0],rbp
    jne .Lready_invalid
    mov rdx,[rbx+0xe8]
    test rdx,rdx
    je .Lready_invalid
    cmp rdx,[rsp+40]
    jne .Lready_invalid
    cmp byte ptr [rbx+0x74],0
    jne .Lready_invalid
    cmp byte ptr [rbx+0x139],0
    jne .Lready_invalid
    cmp byte ptr [rbx+0x141],0
    jne .Lready_invalid
    cmp byte ptr [rbx+0x142],1
    jne .Lready_invalid
    mov edx,[rbx+0xf0]
    cmp edx,[rsp+8]
    jne .Lready_invalid
    cmp qword ptr [rbp+0x68],0
    jne .Lready_invalid
    cmp qword ptr [rbp+0x70],0
    je .Lready_invalid
    cmp dword ptr [rbp+0xcc],2
    jne .Lready_invalid
    # Reuse the existing pending-start token. Explicit stop/reset/release,
    # token collision or missed lifecycle update cancels any extra read.
    cmp dword ptr [rip+grace_data+4],0
    jne .Lready_invalid
    mov r8,rbx
    shr r8,3
    and r8d,63
    shl r8d,5
    lea r9,[rip+pair_slots]
    add r8,r9
    cmp dword ptr [r8+24],1
    jne .Lready_invalid
    cmp [r8],rbx
    jne .Lready_invalid
    cmp [r8+8],rbp
    jne .Lready_invalid
    mov rdx,[rbx+0xe8]
    cmp [r8+16],rdx
    jne .Lready_invalid
    mov edx,[rip+grace_data+16]
    cmp [r8+28],edx
    jne .Lready_invalid
    mov edx,[rbp+0x60]
    cmp edx,[rsp+8]
    jbe .Lready_invalid
    mov edx,[rsp+24]
    dec edx
    cmp edx,131071
    ja .Lready_invalid
    mov eax,1
.Lready_invalid:
    ret

ready_wake:
    mov rdi,[rip+cache_global]
    test rdi,rdi
    je .Lready_wake_done
    xor esi,esi
    mov edx,-1
    jmp native_notify
.Lready_wake_done:
    ret

# The declaration hook already validated scope, new state, file and size.
# Request the whole short effect, without copying or blocking on cache completion.
ready_prefetch:
    sub rsp,8
    mov ecx,[rdi+0x60]
    xor esi,esi
    xor edx,edx
    xor r8d,r8d
    call native_sample_read
    call ready_wake
    add rsp,8
    ret

.text
# Keep the previous scene-track policy. All other named sound resources can
# use the short-effect guard/readiness path, whose size/lifecycle gates remain
# in its callers. Each comparison stops before reading beyond a short name.
# Preserve RAX, R9 and R10: the original scope caller keeps live values there.
.global grace_scope
grace_scope:
    call legacy_scope
    cmp ecx,1
    je .Lgeneral_return
    push rcx
    mov rdi,r11
    cmp byte ptr [rdi+0],115
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+1],111
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+2],117
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+3],110
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+4],100
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+5],47
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+6],118
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+7],111
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+8],105
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+9],99
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+10],101
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+11],95
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+12],116
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+13],97
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+14],108
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+15],107
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+16],47
    jne .Lcut_scope_miss
    add rdi,17
    xor r8d,r8d
.Lcut_language:
    mov dl,[rdi]
    test dl,dl
    je .Lcut_scope_miss
    cmp dl,47
    je .Lcut_folder
    inc r8d
    cmp r8d,32
    ja .Lcut_scope_miss
    inc rdi
    jmp .Lcut_language
.Lcut_folder:
    test r8d,r8d
    je .Lcut_scope_miss
    cmp byte ptr [rdi+0],47
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+1],99
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+2],117
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+3],116
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+4],47
    jne .Lcut_scope_miss
    cmp byte ptr [rdi+5],0
    je .Lcut_scope_miss
    pop rcx
    mov ecx,1
    jmp .Lgeneral_return
.Lcut_scope_miss:
    pop rcx
    test ecx,ecx
    jne .Lgeneral_return
    cmp byte ptr [r11],115
    jne .Lgeneral_return
    cmp byte ptr [r11+1],111
    jne .Lgeneral_return
    cmp byte ptr [r11+2],117
    jne .Lgeneral_return
    cmp byte ptr [r11+3],110
    jne .Lgeneral_return
    cmp byte ptr [r11+4],100
    jne .Lgeneral_return
    cmp byte ptr [r11+5],47
    jne .Lgeneral_return
    cmp byte ptr [r11+6],0
    je .Lgeneral_return
    mov ecx,2
.Lgeneral_return:
    ret

# Resource-load prefetch stays narrow: the previously tested four groups,
# plus every UI group. Other classes receive on-demand first-read retries,
# avoiding whole-level speculative prefetch for all short environmental SFX.
.global prefetch_scope
prefetch_scope:
    call legacy_scope
    test ecx,ecx
    jne .Lui_return
    cmp byte ptr [r11],115
    jne .Lui_return
    cmp byte ptr [r11+1],111
    jne .Lui_return
    cmp byte ptr [r11+2],117
    jne .Lui_return
    cmp byte ptr [r11+3],110
    jne .Lui_return
    cmp byte ptr [r11+4],100
    jne .Lui_return
    cmp byte ptr [r11+5],47
    jne .Lui_return
    cmp byte ptr [r11+6],117
    jne .Lui_return
    cmp byte ptr [r11+7],105
    jne .Lui_return
    cmp byte ptr [r11+8],47
    jne .Lui_return
    cmp byte ptr [r11+9],0
    je .Lui_return
    mov ecx,2
.Lui_return:
    ret
