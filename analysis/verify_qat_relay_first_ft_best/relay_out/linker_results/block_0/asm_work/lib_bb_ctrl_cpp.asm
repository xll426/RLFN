# 1 "lib_bb_ctrl.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "lib_bb_ctrl.asm"
LIB_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "lib_bb_ctrl.asm" 2
# 1 "lib.h" 1
# 5 "lib_bb_ctrl.asm" 2
    mov r3.lo 0xffff
    mov r3.hi 0x0
    mov ccm.s15 r3

    mov r2 0
    bl 1072
    mov r0.lo 0x0
    mov r0.hi 0x10
    st r2 r0 (32)
    ld r2 r1 (13* 4)
    nop.2
    mov r5.hi 0
    mov r5.lo 58240
    mov r0.lo 0
    mov r0.hi 0
    add r2 r2 r5
LIB_HEX_L2LD_LOOP :
    mov r3 268
    ucmp.eq p0 r0 0
    mov.p0 r4 3724
    ucmp.eq p0 r0 1
    mov.p0 r4 3794
    ucmp.eq p0 r0 2
    mov.p0 r4 3148
    ucmp.eq p0 r0 3
    mov.p0 r4 3668
    ucmp.eq p0 r0 4
    mov.p0 r4 3794
    ucmp.eq p0 r0 5
    mov.p0 r4 3244
    ucmp.eq p0 r0 6
    mov.p0 r4 3610
    ucmp.eq p0 r0 7
    mov.p0 r4 3334
    ucmp.eq p0 r0 8
    mov.p0 r4 3794
    ucmp.eq p0 r0 9
    mov.p0 r4 2872
    ucmp.eq p0 r0 10
    mov.p0 r4 3254
    ucmp.eq p0 r0 11
    mov.p0 r4 0
    ucmp.eq p0 r0 12
    mov.p0 r4 0
    ucmp.eq p0 r0 13
    mov.p0 r4 0
    ucmp.eq p0 r0 14
    mov.p0 r4 0
    ucmp.eq p0 r0 15
    mov.p0 r4 0
    ucmp.eq p0 r0 16
    mov.p0 r4 0
    ucmp.eq p0 r0 17
    mov.p0 r4 0
    ucmp.eq p0 r0 18
    mov.p0 r4 0
    ucmp.eq p0 r0 19
    mov.p0 r4 0
    ucmp.eq p0 r0 20
    mov.p0 r4 0
    ucmp.eq p0 r0 21
    mov.p0 r4 0
    ucmp.eq p0 r0 22
    mov.p0 r4 0
    ucmp.eq p0 r0 23
    mov.p0 r4 0
    ucmp.eq p0 r0 24
    mov.p0 r4 0
    ucmp.eq p0 r0 25
    mov.p0 r4 0
    ucmp.eq p0 r0 26
    mov.p0 r4 0
    ucmp.eq p0 r0 27
    mov.p0 r4 0
    ucmp.eq p0 r0 28
    mov.p0 r4 0
    ucmp.eq p0 r0 29
    mov.p0 r4 0
    ucmp.eq p0 r0 30
    mov.p0 r4 0
    ucmp.eq p0 r0 31
    mov.p0 r4 0
    mov r8 0x4
    mov r9 1
    mov pdma.s3 r8
    mov pdma.s5 r9
    mov pdma.s0 r2
    mov pdma.s1 r3
    mov pdma.s2 r4
    mov pdma.s7 r9
    lsl r5 r4 4
    add r0 r0 1
    add r2 r2 r5
    mov r8.lo (200*16)
    mov r8.hi (0x10)
    st r0 r8 (12* 4)
    st r2 r8 (13* 4)
    cu.wo.eodma
    ld r11 r1 (36* 4)
    ld r13 r8 (45* 4)
    ld r7 r8 (44* 4)
    mov r4 mbox1.s1
    mov r0 mbox1.s0
    mov r2 mbox1.s1
    nop.4
    cmp.ne p0 r4 r2
    mov.p0 r0 0
    mov r4 mbox5.s0
    mov r6 mbox5.s1
    lsr r11 r11 4
    and r11 r11 0x3
    cmp.ge p0 r11 0x2
    sub r4 r0 r4
    subc r6 r2 r6
    cu.wo.pdma
    nop
    mov.p0 mbox0.s28 r13
    st.nmi.p0 r4 r7 0
    bl 1072
    nop
    nop
LIB_HEX_L2LD_JUMP :
    nop
    mov r8.lo (200*16)
    mov r8.hi (0x10)
    ld r0 r8 (12* 4)
    ld r2 r8 (13* 4)
    nop.3
    mov r7 11
    cmp.lt p0 r0 r7
    nop.2
    b.p0 LIB_HEX_L2LD_LOOP
    nop
    nop
    nop
    return
    mov r2 -1
    mov mbox5.s3 r2
    nop
