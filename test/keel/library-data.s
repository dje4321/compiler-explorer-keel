.intel_syntax noprefix
.text
.cfi_sections .debug_frame
.file 0 "/src" "/src/example.kl"
.file 1 "/src/example.kl"
.file 2 "/<keel>" "std/x86_64-linux-none/program.kl"
.file 3 "/<keel>" "std/x86_64-linux-none/x64.kl"
.file 4 "/<keel>" "std/linux.kl"
.file 5 "/<keel>" "std/print.kl"
.file 6 "/src/greet.kl"
.file 7 "/<keel>" "prelude_x64.kl"
.file 8 "/<keel>" "target_x86_64-linux-none.kl"
.file 9 "/<keel>" "softfloat.kl"
.file 10 "/<keel>" "softfloat_wide.kl"

# main
.section .text.main,"ax",@progbits
.global main
main:
    .loc 1 4 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    .loc 1 5 5 prologue_end
    lea rax, [rip+.Lstr1]
    mov r11, rax
    mov rdi, r11
    mov rsi, 0xa
    call void___print___p_a_ne_u8__ne_u64
    .loc 1 6 5
    call void___greet___void
    .loc 1 7 5
    xor eax, eax
.L0_1:
    .loc 1 8 1
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg1:

# main
.section .text.ne_u8___main___p_ne_u64__p_a_p_a_ne_u8,"ax",@progbits
.global ne_u8___main___p_ne_u64__p_a_p_a_ne_u8
ne_u8___main___p_ne_u64__p_a_p_a_ne_u8:
    .loc 2 17 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    sub rsp, 16
    mov qword ptr [rbp-8], rbx
    mov qword ptr [rbp-16], r12
    mov rbx, rdi
    mov r12, rsi
    .loc 2 18 5 prologue_end
    call main
.L1_1:
    .loc 2 19 1
    mov rbx, qword ptr [rbp-8]
    mov r12, qword ptr [rbp-16]
    mov rsp, rbp
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg2:

# print
.section .text.void___print___p_a_ne_u8__ne_u64,"ax",@progbits
.global void___print___p_a_ne_u8__ne_u64
void___print___p_a_ne_u8__ne_u64:
    .loc 2 31 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    sub rsp, 16
    mov qword ptr [rbp-8], rbx
    mov qword ptr [rbp-16], r12
    mov rbx, rdi
    mov r12, rsi
    .loc 2 32 5 prologue_end
    mov rdi, rbx
    mov rsi, r12
    call void___write___p_a_ne_u8__ne_u64
    .loc 2 33 5
.L4_1:
    .loc 2 34 1
    mov rbx, qword ptr [rbp-8]
    mov r12, qword ptr [rbp-16]
    mov rsp, rbp
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg5:

# write
.section .text.void___write___p_a_ne_u8__ne_u64,"ax",@progbits
.global void___write___p_a_ne_u8__ne_u64
void___write___p_a_ne_u8__ne_u64:
    .loc 4 27 1
    .cfi_startproc
    mov r10, rdi
    mov r9, rsi
    .loc 4 28 5 prologue_end
    mov rsi, r10
    mov rdx, r9
    mov rdi, 0x1
    mov eax, 1
    syscall
    mov r8, rax
    .loc 4 29 5
.L5_1:
    .loc 4 30 1
    ret
    .cfi_endproc
.Ldbg6:

# greet
.section .text.void___greet___void,"ax",@progbits
.global void___greet___void
void___greet___void:
    .loc 6 5 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    .loc 6 6 5 prologue_end
    lea rax, [rip+.Lstr3]
    mov r11, rax
    mov rdi, r11
    mov rsi, 0x11
    call void___print___p_a_ne_u8__ne_u64
    .loc 6 7 5
    lea rax, [rip+global_a2_ne_u8___mark]
    mov r11, rax
    mov rdi, r11
    mov rsi, 0x2
    call void___print___p_a_ne_u8__ne_u64
    .loc 6 8 5
.L21_1:
    .loc 6 9 1
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg46:

# _start (naked)
.section .text._start,"ax",@progbits
.global _start
_start:
    mov rdi, rsp
    lea rsi, [rsp+8]
    and rsp, -16
    call keel_linux_start
    ud2

# keel_linux_relocate
.section .text.void___keel_linux_relocate___void,"ax",@progbits
.global void___keel_linux_relocate___void
void___keel_linux_relocate___void:
    .loc 8 71 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    sub rsp, 64
    mov qword ptr [rbp-32], rbx
    mov qword ptr [rbp-40], r12
    mov qword ptr [rbp-48], r13
    mov qword ptr [rbp-56], r14
    mov qword ptr [rbp-64], r15
    .loc 8 73 5 prologue_end
    .loc 8 74 5
    .loc 8 75 5
    .loc 8 76 5
    .loc 8 77 5
    lea rax, [rip+__ehdr_start]
    mov qword ptr [rbp-8], rax
    .loc 8 78 5
    xor r14d, r14d
    .loc 8 79 5
    mov qword ptr [rbp-16], 0
    .loc 8 80 5
    xor r15d, r15d
    .loc 8 81 5
    mov qword ptr [rbp-24], 0
    .loc 8 82 5
    xor ebx, ebx
    .loc 8 83 5
.L80_2:
    lea rax, [rip+_DYNAMIC]
    push rax
    mov rax, rbx
    imul rax, rax, 16
    pop rcx
    add rax, rcx
    mov rax, qword ptr [rax]
    mov rsi, rax
    cmp rsi, 0
    je .L80_3
.L80_4:
.Ldbg104:
    .loc 8 84 9
    lea rax, [rip+_DYNAMIC]
    push rax
    mov rax, rbx
    imul rax, rax, 16
    pop rcx
    add rax, rcx
    mov rax, qword ptr [rax]
    mov r12, rax
    .loc 8 85 9
    lea rax, [rip+_DYNAMIC]
    push rax
    mov rax, rbx
    imul rax, rax, 16
    pop rcx
    add rax, rcx
    add rax, 8
    mov rax, qword ptr [rax]
    mov r13, rax
    .loc 8 86 9
.L80_6:
    cmp r12, 7
    jne .L80_8
.L80_10:
.Ldbg105:
    .loc 8 87 13
    mov rax, r13
    mov r14, rax
.Ldbg106:
.L80_11:
    jmp .L80_7
.L80_8:
.L80_12:
    cmp r12, 8
    jne .L80_14
.L80_16:
.Ldbg107:
    .loc 8 89 13
    mov rax, r13
    mov qword ptr [rbp-16], rax
.Ldbg108:
.L80_17:
    jmp .L80_13
.L80_14:
.L80_18:
    cmp r12, 36
    jne .L80_20
.L80_22:
.Ldbg109:
    .loc 8 91 13
    mov rax, r13
    mov r15, rax
.Ldbg110:
.L80_23:
    jmp .L80_19
.L80_20:
.L80_24:
    cmp r12, 35
    jne .L80_26
.L80_28:
.Ldbg111:
    .loc 8 93 13
    mov rax, r13
    mov qword ptr [rbp-24], rax
.Ldbg112:
.L80_29:
.L80_26:
.L80_27:
.L80_25:
.L80_21:
.L80_19:
.L80_15:
.L80_13:
.L80_9:
.L80_7:
    .loc 8 95 9
    add rbx, 1
.Ldbg113:
.L80_5:
    jmp .L80_2
.L80_3:
    .loc 8 97 5
.L80_30:
    cmp r14, 0
    je .L80_32
.L80_34:
.Ldbg114:
    .loc 8 98 9
    mov rax, qword ptr [rbp-8]
    mov r11, rax
    mov rax, qword ptr [rbp-8]
    add rax, r14
    mov r10, rax
    mov rax, qword ptr [rbp-16]
    mov rcx, 0x18
    xor edx, edx
    div rcx
    mov r9, rax
    mov rdi, r11
    mov rsi, r10
    mov rdx, r9
    call void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64
.Ldbg115:
.L80_35:
.L80_32:
.L80_33:
.L80_31:
    .loc 8 100 5
.L80_36:
    cmp r15, 0
    je .L80_38
.L80_40:
.Ldbg116:
    .loc 8 101 9
    mov rax, qword ptr [rbp-8]
    mov r11, rax
    mov rax, qword ptr [rbp-8]
    add rax, r15
    mov r10, rax
    mov rax, qword ptr [rbp-24]
    mov rcx, 0x8
    xor edx, edx
    div rcx
    mov r9, rax
    mov rdi, r11
    mov rsi, r10
    mov rdx, r9
    call void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64
.Ldbg117:
.L80_41:
.L80_38:
.L80_39:
.L80_37:
    .loc 8 103 5
.L80_1:
    .loc 8 104 1
    mov rbx, qword ptr [rbp-32]
    mov r12, qword ptr [rbp-40]
    mov r13, qword ptr [rbp-48]
    mov r14, qword ptr [rbp-56]
    mov r15, qword ptr [rbp-64]
    mov rsp, rbp
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg118:

# keel_linux_apply_rela
.section .text.void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64,"ax",@progbits
.global void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64
void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64:
    .loc 8 108 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    sub rsp, 16
    mov qword ptr [rbp-8], rbx
    mov r11, rsi
    .loc 8 109 5 prologue_end
    .loc 8 110 5
    .loc 8 111 5
    xor r10d, r10d
    .loc 8 112 5
.L81_2:
    cmp r10, rdx
    jae .L81_3
.L81_4:
.Ldbg119:
    .loc 8 113 9
    mov rax, r11
    push rax
    mov rax, r10
    imul rax, rax, 24
    pop rcx
    add rax, rcx
    add rax, 8
    mov rax, qword ptr [rax]
    mov rcx, 0xffffffff
    and rax, rcx
    mov r9, rax
    .loc 8 114 9
.L81_6:
    cmp r9, 8
    jne .L81_8
.L81_10:
.Ldbg120:
    .loc 8 115 13
    mov rax, rdi
    push rax
    mov rax, r11
    push rax
    mov rax, r10
    imul rax, rax, 24
    pop rcx
    add rax, rcx
    mov rax, qword ptr [rax]
    mov rcx, rax
    pop rax
    add rax, rcx
    mov r8, rax
    .loc 8 116 13
    mov rax, r8
    mov rbx, rax
    mov rax, rdi
    push rax
    mov rax, r11
    push rax
    mov rax, r10
    imul rax, rax, 24
    pop rcx
    add rax, rcx
    add rax, 16
    mov rax, qword ptr [rax]
    mov rcx, rax
    pop rax
    add rax, rcx
    mov rcx, rbx
    mov qword ptr [rcx+0], rax
.Ldbg121:
.L81_11:
    jmp .L81_7
.L81_8:
.L81_12:
    cmp r9, 0
    je .L81_14
.L81_16:
.Ldbg122:
    .loc 8 118 13
    ud2
.Ldbg123:
.L81_17:
.L81_14:
.L81_15:
.L81_13:
.L81_9:
.L81_7:
    .loc 8 120 9
    add r10, 1
.Ldbg124:
.L81_5:
    jmp .L81_2
.L81_3:
    .loc 8 122 5
.L81_1:
    .loc 8 123 1
    mov rbx, qword ptr [rbp-8]
    mov rsp, rbp
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg125:

# keel_linux_apply_relr
.section .text.void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64,"ax",@progbits
.global void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64
void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64:
    .loc 8 129 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    sub rsp, 48
    mov qword ptr [rbp-16], rbx
    mov qword ptr [rbp-24], r12
    mov qword ptr [rbp-32], r13
    mov qword ptr [rbp-40], r14
    mov qword ptr [rbp-48], r15
    mov r11, rsi
    .loc 8 130 5 prologue_end
    xor r12d, r12d
    .loc 8 131 5
    xor r13d, r13d
    .loc 8 132 5
.L82_2:
    cmp r13, rdx
    jae .L82_3
.L82_4:
.Ldbg126:
    .loc 8 133 9
    mov rax, r11
    push rax
    mov rax, r13
    imul rax, rax, 8
    pop rcx
    add rax, rcx
    mov rax, qword ptr [rax]
    mov rbx, rax
    .loc 8 134 9
.L82_6:
    mov rax, rbx
    and rax, 1
    mov rsi, rax
    cmp rsi, 0
    jne .L82_8
.L82_10:
.Ldbg127:
    .loc 8 135 13
    mov rax, rdi
    add rax, rbx
    mov r14, rax
    .loc 8 136 13
    mov rax, r14
    mov qword ptr [rbp-8], rax
    mov rax, r14
    mov rax, qword ptr [rax]
    add rax, rdi
    mov rcx, qword ptr [rbp-8]
    mov qword ptr [rcx+0], rax
    .loc 8 137 13
    mov rax, rdi
    add rax, rbx
    add rax, 8
    mov r12, rax
.Ldbg128:
.L82_11:
    jmp .L82_7
.L82_8:
.L82_12:
.Ldbg129:
    .loc 8 139 13
    mov rax, rbx
    shr rax, 1
    mov r10, rax
    .loc 8 140 13
    mov rax, r12
    mov r9, rax
    .loc 8 141 13
.L82_14:
    cmp r10, 0
    je .L82_15
.L82_16:
.Ldbg130:
    .loc 8 142 17
.L82_18:
    mov rax, r10
    and rax, 1
    mov rsi, rax
    cmp rsi, 0
    je .L82_20
.L82_22:
.Ldbg131:
    .loc 8 143 21
    mov rax, r9
    mov r8, rax
    .loc 8 144 21
    mov rax, r8
    mov r15, rax
    mov rax, r8
    mov rax, qword ptr [rax]
    add rax, rdi
    mov rcx, r15
    mov qword ptr [rcx+0], rax
.Ldbg132:
.L82_23:
.L82_20:
.L82_21:
.L82_19:
    .loc 8 146 17
    shr r10, 1
    .loc 8 147 17
    add r9, 8
.Ldbg133:
.L82_17:
    jmp .L82_14
.L82_15:
    .loc 8 149 13
    mov rax, 0x3f
    imul rax, 8
    mov rcx, rax
    add r12, rcx
.Ldbg134:
.L82_13:
.L82_9:
.L82_7:
    .loc 8 151 9
    add r13, 1
.Ldbg135:
.L82_5:
    jmp .L82_2
.L82_3:
    .loc 8 153 5
.L82_1:
    .loc 8 154 1
    mov rbx, qword ptr [rbp-16]
    mov r12, qword ptr [rbp-24]
    mov r13, qword ptr [rbp-32]
    mov r14, qword ptr [rbp-40]
    mov r15, qword ptr [rbp-48]
    mov rsp, rbp
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg136:

# keel_linux_start
.section .text.keel_linux_start,"ax",@progbits
.global keel_linux_start
keel_linux_start:
    .loc 8 156 1
    .cfi_startproc
    push rbp
    .cfi_def_cfa_offset 16
    .cfi_offset rbp, -16
    mov rbp, rsp
    .cfi_def_cfa_register rbp
    sub rsp, 16
    mov qword ptr [rbp-8], rbx
    mov qword ptr [rbp-16], r12
    mov rbx, rdi
    mov r12, rsi
    .loc 8 157 5 prologue_end
    call void___keel_linux_relocate___void
    .loc 8 158 5
    mov rax, rbx
    mov r10, rax
    mov rax, r12
    mov r9, rax
    mov rdi, r10
    mov rsi, r9
    call ne_u8___main___p_ne_u64__p_a_p_a_ne_u8
    mov rdi, rax
    mov eax, 231
    syscall
.L83_1:
    .loc 8 159 1
    mov rbx, qword ptr [rbp-8]
    mov r12, qword ptr [rbp-16]
    mov rsp, rbp
    .cfi_def_cfa rsp, 16
    pop rbp
    .cfi_def_cfa_offset 8
    ret
    .cfi_endproc
.Ldbg137:

.section .rodata.keel_str1,"a",@progbits
.Lstr1:
    # keel .loc 1 4 1
    .byte 102, 114, 111, 109, 32, 109, 97, 105, 110, 10
.section .rodata.keel_str3,"a",@progbits
.Lstr3:
    # keel .loc 6 5 1
    .byte 102, 114, 111, 109, 32, 116, 104, 101, 32, 108, 105, 98, 114, 97, 114, 121, 10

.section .data.global_a2_ne_u8___mark,"aw",@progbits
    .balign 1
.global global_a2_ne_u8___mark
global_a2_ne_u8___mark:
    # keel .loc 6 3 1
    .byte 33, 10

.section .debug_abbrev,"",@progbits
.Ldebug_abbrev_start:
    .uleb128 1
    .uleb128 17
    .byte 1
    .uleb128 37
    .uleb128 8
    .uleb128 19
    .uleb128 15
    .uleb128 3
    .uleb128 8
    .uleb128 27
    .uleb128 8
    .uleb128 17
    .uleb128 1
    .uleb128 85
    .uleb128 23
    .uleb128 16
    .uleb128 23
    .byte 0, 0
    .uleb128 2
    .uleb128 46
    .byte 1
    .uleb128 3
    .uleb128 8
    .uleb128 58
    .uleb128 15
    .uleb128 59
    .uleb128 15
    .uleb128 73
    .uleb128 19
    .uleb128 17
    .uleb128 1
    .uleb128 18
    .uleb128 7
    .uleb128 64
    .uleb128 24
    .uleb128 63
    .uleb128 25
    .uleb128 135
    .uleb128 12
    .byte 0, 0
    .uleb128 3
    .uleb128 46
    .byte 1
    .uleb128 3
    .uleb128 8
    .uleb128 58
    .uleb128 15
    .uleb128 59
    .uleb128 15
    .uleb128 17
    .uleb128 1
    .uleb128 18
    .uleb128 7
    .uleb128 64
    .uleb128 24
    .uleb128 63
    .uleb128 25
    .uleb128 135
    .uleb128 12
    .byte 0, 0
    .uleb128 4
    .uleb128 5
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 58
    .uleb128 15
    .uleb128 59
    .uleb128 15
    .uleb128 73
    .uleb128 19
    .uleb128 2
    .uleb128 24
    .byte 0, 0
    .uleb128 5
    .uleb128 52
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 58
    .uleb128 15
    .uleb128 59
    .uleb128 15
    .uleb128 73
    .uleb128 19
    .uleb128 2
    .uleb128 24
    .byte 0, 0
    .uleb128 6
    .uleb128 11
    .byte 1
    .uleb128 17
    .uleb128 1
    .uleb128 18
    .uleb128 7
    .byte 0, 0
    .uleb128 7
    .uleb128 36
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 62
    .uleb128 11
    .uleb128 11
    .uleb128 15
    .byte 0, 0
    .uleb128 8
    .uleb128 36
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 62
    .uleb128 11
    .uleb128 11
    .uleb128 15
    .uleb128 13
    .uleb128 15
    .byte 0, 0
    .uleb128 9
    .uleb128 36
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 62
    .uleb128 11
    .uleb128 11
    .uleb128 15
    .uleb128 101
    .uleb128 11
    .byte 0, 0
    .uleb128 10
    .uleb128 36
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 62
    .uleb128 11
    .uleb128 11
    .uleb128 15
    .uleb128 13
    .uleb128 15
    .uleb128 101
    .uleb128 11
    .byte 0, 0
    .uleb128 11
    .uleb128 15
    .byte 0
    .uleb128 73
    .uleb128 19
    .uleb128 11
    .uleb128 11
    .byte 0, 0
    .uleb128 12
    .uleb128 15
    .byte 0
    .uleb128 11
    .uleb128 11
    .byte 0, 0
    .uleb128 13
    .uleb128 19
    .byte 1
    .uleb128 3
    .uleb128 8
    .uleb128 11
    .uleb128 15
    .byte 0, 0
    .uleb128 14
    .uleb128 13
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 73
    .uleb128 19
    .uleb128 56
    .uleb128 15
    .byte 0, 0
    .uleb128 15
    .uleb128 13
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 73
    .uleb128 19
    .uleb128 107
    .uleb128 15
    .uleb128 13
    .uleb128 15
    .byte 0, 0
    .uleb128 16
    .uleb128 13
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 73
    .uleb128 19
    .uleb128 56
    .uleb128 15
    .uleb128 52
    .uleb128 25
    .byte 0, 0
    .uleb128 17
    .uleb128 1
    .byte 1
    .uleb128 73
    .uleb128 19
    .uleb128 81
    .uleb128 15
    .byte 0, 0
    .uleb128 18
    .uleb128 1
    .byte 1
    .uleb128 73
    .uleb128 19
    .uleb128 81
    .uleb128 15
    .uleb128 11
    .uleb128 15
    .byte 0, 0
    .uleb128 19
    .uleb128 1
    .byte 1
    .uleb128 73
    .uleb128 19
    .uleb128 46
    .uleb128 15
    .byte 0, 0
    .uleb128 20
    .uleb128 33
    .byte 0
    .uleb128 34
    .uleb128 15
    .uleb128 55
    .uleb128 15
    .byte 0, 0
    .uleb128 21
    .uleb128 33
    .byte 0
    .uleb128 34
    .uleb128 15
    .byte 0, 0
    .uleb128 22
    .uleb128 4
    .byte 1
    .uleb128 3
    .uleb128 8
    .uleb128 73
    .uleb128 19
    .uleb128 11
    .uleb128 15
    .byte 0, 0
    .uleb128 23
    .uleb128 4
    .byte 1
    .uleb128 3
    .uleb128 8
    .uleb128 73
    .uleb128 19
    .uleb128 11
    .uleb128 15
    .uleb128 101
    .uleb128 11
    .byte 0, 0
    .uleb128 24
    .uleb128 40
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 28
    .uleb128 15
    .byte 0, 0
    .uleb128 25
    .uleb128 40
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 28
    .uleb128 13
    .byte 0, 0
    .uleb128 26
    .uleb128 21
    .byte 1
    .uleb128 73
    .uleb128 19
    .byte 0, 0
    .uleb128 27
    .uleb128 21
    .byte 1
    .byte 0, 0
    .uleb128 28
    .uleb128 5
    .byte 0
    .uleb128 73
    .uleb128 19
    .byte 0, 0
    .uleb128 29
    .uleb128 51
    .byte 1
    .uleb128 21
    .uleb128 19
    .byte 0, 0
    .uleb128 30
    .uleb128 25
    .byte 1
    .uleb128 22
    .uleb128 15
    .byte 0, 0
    .uleb128 31
    .uleb128 22
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 73
    .uleb128 19
    .byte 0, 0
    .uleb128 32
    .uleb128 52
    .byte 0
    .uleb128 3
    .uleb128 8
    .uleb128 58
    .uleb128 15
    .uleb128 59
    .uleb128 15
    .uleb128 73
    .uleb128 19
    .uleb128 63
    .uleb128 25
    .uleb128 2
    .uleb128 24
    .byte 0, 0
    .byte 0

.section .debug_rnglists,"",@progbits
    .long .Lrnglists_end - .Lrnglists_start
.Lrnglists_start:
    .short 5
    .byte 8
    .byte 0
    .long 0
.Lrnglist0:
    .byte 7
    .quad main
    .uleb128 .Ldbg1 - main
    .byte 7
    .quad ne_u8___main___p_ne_u64__p_a_p_a_ne_u8
    .uleb128 .Ldbg2 - ne_u8___main___p_ne_u64__p_a_p_a_ne_u8
    .byte 7
    .quad void___print___p_a_ne_u8__ne_u64
    .uleb128 .Ldbg5 - void___print___p_a_ne_u8__ne_u64
    .byte 7
    .quad void___write___p_a_ne_u8__ne_u64
    .uleb128 .Ldbg6 - void___write___p_a_ne_u8__ne_u64
    .byte 7
    .quad void___greet___void
    .uleb128 .Ldbg46 - void___greet___void
    .byte 7
    .quad void___keel_linux_relocate___void
    .uleb128 .Ldbg118 - void___keel_linux_relocate___void
    .byte 7
    .quad void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64
    .uleb128 .Ldbg125 - void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64
    .byte 7
    .quad void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64
    .uleb128 .Ldbg136 - void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64
    .byte 7
    .quad keel_linux_start
    .uleb128 .Ldbg137 - keel_linux_start
    .byte 0
.Lrnglists_end:

.section .debug_info,"",@progbits
.Ldebug_info_start:
    .long .Ldebug_info_end - .Ldebug_info_unit
.Ldebug_info_unit:
    .short 5
    .byte 1
    .byte 8
    .long .Ldebug_abbrev_start
    .uleb128 1
    .asciz "keel 0.1.0-alpha"
    .uleb128 35660
    .asciz "/src/example.kl"
    .asciz "/src"
    .quad 0
    .long .Lrnglist0
    .long .Ldebug_line_start
    .uleb128 2
    .asciz "main"
    .uleb128 1
    .uleb128 4
    .long .Ldt1 - .Ldebug_info_start
    .quad main
    .quad .Ldbg1 - main
    .uleb128 2
    .byte 118, 0
    .byte 0
    .byte 0
    .uleb128 2
    .asciz "main"
    .uleb128 2
    .uleb128 17
    .long .Ldt1 - .Ldebug_info_start
    .quad ne_u8___main___p_ne_u64__p_a_p_a_ne_u8
    .quad .Ldbg2 - ne_u8___main___p_ne_u64__p_a_p_a_ne_u8
    .uleb128 2
    .byte 118, 0
    .byte 0
    .uleb128 4
    .asciz "argc"
    .uleb128 2
    .uleb128 17
    .long .Ldt2 - .Ldebug_info_start
    .uleb128 1
    .byte 83
    .uleb128 4
    .asciz "argv"
    .uleb128 2
    .uleb128 17
    .long .Ldt3 - .Ldebug_info_start
    .uleb128 1
    .byte 92
    .byte 0
    .uleb128 3
    .asciz "print"
    .uleb128 2
    .uleb128 31
    .quad void___print___p_a_ne_u8__ne_u64
    .quad .Ldbg5 - void___print___p_a_ne_u8__ne_u64
    .uleb128 2
    .byte 118, 0
    .byte 0
    .uleb128 4
    .asciz "text"
    .uleb128 2
    .uleb128 31
    .long .Ldt4 - .Ldebug_info_start
    .uleb128 1
    .byte 83
    .uleb128 4
    .asciz "len"
    .uleb128 2
    .uleb128 31
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 92
    .byte 0
    .uleb128 3
    .asciz "write"
    .uleb128 4
    .uleb128 27
    .quad void___write___p_a_ne_u8__ne_u64
    .quad .Ldbg6 - void___write___p_a_ne_u8__ne_u64
    .uleb128 1
    .byte 156
    .byte 0
    .uleb128 4
    .asciz "text"
    .uleb128 4
    .uleb128 27
    .long .Ldt4 - .Ldebug_info_start
    .uleb128 1
    .byte 90
    .uleb128 4
    .asciz "len"
    .uleb128 4
    .uleb128 27
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 89
    .byte 0
    .uleb128 3
    .asciz "greet"
    .uleb128 6
    .uleb128 5
    .quad void___greet___void
    .quad .Ldbg46 - void___greet___void
    .uleb128 2
    .byte 118, 0
    .byte 0
    .byte 0
    .uleb128 3
    .asciz "keel_linux_relocate"
    .uleb128 8
    .uleb128 71
    .quad void___keel_linux_relocate___void
    .quad .Ldbg118 - void___keel_linux_relocate___void
    .uleb128 2
    .byte 118, 0
    .byte 0
    .uleb128 5
    .asciz "dt_rela"
    .uleb128 8
    .uleb128 73
    .long .Ldt6 - .Ldebug_info_start
    .uleb128 3
    .byte 16, 7, 159
    .uleb128 5
    .asciz "dt_relasz"
    .uleb128 8
    .uleb128 74
    .long .Ldt6 - .Ldebug_info_start
    .uleb128 3
    .byte 16, 8, 159
    .uleb128 5
    .asciz "dt_relrsz"
    .uleb128 8
    .uleb128 75
    .long .Ldt6 - .Ldebug_info_start
    .uleb128 3
    .byte 16, 35, 159
    .uleb128 5
    .asciz "dt_relr"
    .uleb128 8
    .uleb128 76
    .long .Ldt6 - .Ldebug_info_start
    .uleb128 3
    .byte 16, 36, 159
    .uleb128 5
    .asciz "base"
    .uleb128 8
    .uleb128 77
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 2
    .byte 145, 120
    .uleb128 5
    .asciz "rela"
    .uleb128 8
    .uleb128 78
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 94
    .uleb128 5
    .asciz "rela_size"
    .uleb128 8
    .uleb128 79
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 2
    .byte 145, 112
    .uleb128 5
    .asciz "relr"
    .uleb128 8
    .uleb128 80
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 95
    .uleb128 5
    .asciz "relr_size"
    .uleb128 8
    .uleb128 81
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 2
    .byte 145, 104
    .uleb128 5
    .asciz "i"
    .uleb128 8
    .uleb128 82
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 83
    .uleb128 6
    .quad .Ldbg104
    .quad .Ldbg113 - .Ldbg104
    .uleb128 5
    .asciz "tag"
    .uleb128 8
    .uleb128 84
    .long .Ldt6 - .Ldebug_info_start
    .uleb128 1
    .byte 92
    .uleb128 5
    .asciz "value"
    .uleb128 8
    .uleb128 85
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 93
    .byte 0
    .byte 0
    .uleb128 3
    .asciz "keel_linux_apply_rela"
    .uleb128 8
    .uleb128 108
    .quad void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64
    .quad .Ldbg125 - void___keel_linux_apply_rela___ne_u64__plet_a_ne_KeelLinuxRela__ne_u64
    .uleb128 2
    .byte 118, 0
    .byte 0
    .uleb128 4
    .asciz "base"
    .uleb128 8
    .uleb128 108
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 85
    .uleb128 4
    .asciz "table"
    .uleb128 8
    .uleb128 108
    .long .Ldt7 - .Ldebug_info_start
    .uleb128 1
    .byte 91
    .uleb128 4
    .asciz "count"
    .uleb128 8
    .uleb128 108
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 81
    .uleb128 5
    .asciz "r_none"
    .uleb128 8
    .uleb128 109
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 3
    .byte 16, 0, 159
    .uleb128 5
    .asciz "r_relative"
    .uleb128 8
    .uleb128 110
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 3
    .byte 16, 8, 159
    .uleb128 5
    .asciz "i"
    .uleb128 8
    .uleb128 111
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 90
    .uleb128 6
    .quad .Ldbg119
    .quad .Ldbg124 - .Ldbg119
    .uleb128 5
    .asciz "kind"
    .uleb128 8
    .uleb128 113
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 89
    .uleb128 6
    .quad .Ldbg120
    .quad .Ldbg121 - .Ldbg120
    .uleb128 5
    .asciz "at"
    .uleb128 8
    .uleb128 115
    .long .Ldt2 - .Ldebug_info_start
    .uleb128 1
    .byte 88
    .byte 0
    .byte 0
    .byte 0
    .uleb128 3
    .asciz "keel_linux_apply_relr"
    .uleb128 8
    .uleb128 129
    .quad void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64
    .quad .Ldbg136 - void___keel_linux_apply_relr___ne_u64__plet_a_ne_u64__ne_u64
    .uleb128 2
    .byte 118, 0
    .byte 0
    .uleb128 4
    .asciz "base"
    .uleb128 8
    .uleb128 129
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 85
    .uleb128 4
    .asciz "table"
    .uleb128 8
    .uleb128 129
    .long .Ldt8 - .Ldebug_info_start
    .uleb128 1
    .byte 91
    .uleb128 4
    .asciz "count"
    .uleb128 8
    .uleb128 129
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 81
    .uleb128 5
    .asciz "next"
    .uleb128 8
    .uleb128 130
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 92
    .uleb128 5
    .asciz "i"
    .uleb128 8
    .uleb128 131
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 93
    .uleb128 6
    .quad .Ldbg126
    .quad .Ldbg135 - .Ldbg126
    .uleb128 5
    .asciz "entry"
    .uleb128 8
    .uleb128 133
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 83
    .uleb128 6
    .quad .Ldbg127
    .quad .Ldbg128 - .Ldbg127
    .uleb128 5
    .asciz "at"
    .uleb128 8
    .uleb128 135
    .long .Ldt2 - .Ldebug_info_start
    .uleb128 1
    .byte 94
    .byte 0
    .uleb128 6
    .quad .Ldbg129
    .quad .Ldbg134 - .Ldbg129
    .uleb128 5
    .asciz "bits"
    .uleb128 8
    .uleb128 139
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 90
    .uleb128 5
    .asciz "word"
    .uleb128 8
    .uleb128 140
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 1
    .byte 89
    .uleb128 6
    .quad .Ldbg130
    .quad .Ldbg133 - .Ldbg130
    .uleb128 6
    .quad .Ldbg131
    .quad .Ldbg132 - .Ldbg131
    .uleb128 5
    .asciz "at"
    .uleb128 8
    .uleb128 143
    .long .Ldt2 - .Ldebug_info_start
    .uleb128 1
    .byte 88
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .uleb128 3
    .asciz "keel_linux_start"
    .uleb128 8
    .uleb128 156
    .quad keel_linux_start
    .quad .Ldbg137 - keel_linux_start
    .uleb128 2
    .byte 118, 0
    .byte 1
    .uleb128 4
    .asciz "argc"
    .uleb128 8
    .uleb128 156
    .long .Ldt2 - .Ldebug_info_start
    .uleb128 1
    .byte 83
    .uleb128 4
    .asciz "argv"
    .uleb128 8
    .uleb128 156
    .long .Ldt3 - .Ldebug_info_start
    .uleb128 1
    .byte 92
    .byte 0
    .uleb128 32
    .asciz "mark"
    .uleb128 6
    .uleb128 3
    .long .Ldt9 - .Ldebug_info_start
    .uleb128 9
    .byte 3
    .quad global_a2_ne_u8___mark
.Ldt1:
    .uleb128 7
    .asciz "u8"
    .byte 7
    .uleb128 1
.Ldt2:
    .uleb128 11
    .long .Ldt5 - .Ldebug_info_start
    .byte 8
.Ldt3:
    .uleb128 11
    .long .Ldt10 - .Ldebug_info_start
    .byte 8
.Ldt4:
    .uleb128 11
    .long .Ldt11 - .Ldebug_info_start
    .byte 8
.Ldt5:
    .uleb128 7
    .asciz "u64"
    .byte 7
    .uleb128 8
.Ldt6:
    .uleb128 7
    .asciz "i64"
    .byte 5
    .uleb128 8
.Ldt7:
    .uleb128 11
    .long .Ldt12 - .Ldebug_info_start
    .byte 8
.Ldt8:
    .uleb128 11
    .long .Ldt13 - .Ldebug_info_start
    .byte 8
.Ldt9:
    .uleb128 18
    .long .Ldt1 - .Ldebug_info_start
    .uleb128 1
    .uleb128 2
    .uleb128 20
    .uleb128 0
    .uleb128 2
    .byte 0
.Ldt10:
    .uleb128 17
    .long .Ldt4 - .Ldebug_info_start
    .uleb128 8
    .uleb128 21
    .uleb128 0
    .byte 0
.Ldt11:
    .uleb128 17
    .long .Ldt1 - .Ldebug_info_start
    .uleb128 1
    .uleb128 21
    .uleb128 0
    .byte 0
.Ldt12:
    .uleb128 17
    .long .Ldt14 - .Ldebug_info_start
    .uleb128 24
    .uleb128 21
    .uleb128 0
    .byte 0
.Ldt13:
    .uleb128 17
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 8
    .uleb128 21
    .uleb128 0
    .byte 0
.Ldt14:
    .uleb128 13
    .asciz "KeelLinuxRela"
    .uleb128 24
    .uleb128 14
    .asciz "offset"
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 0
    .uleb128 14
    .asciz "info"
    .long .Ldt5 - .Ldebug_info_start
    .uleb128 8
    .uleb128 14
    .asciz "addend"
    .long .Ldt6 - .Ldebug_info_start
    .uleb128 16
    .byte 0
    .byte 0
.Ldebug_info_end:

.section .debug_line,"",@progbits
.Ldebug_line_start:

.section .note.GNU-stack,"",@progbits
