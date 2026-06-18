IRQ_TASK_STATUS_LABEL:

    ## get the exe id & sub task cnt
    ld  r2 r1 CM_TASK_CNT_OFFSET
    ld  r3 r1 CM_DESCRIPTOR_ID_OFFSET
    mov r0.lo CM_BASE_ADDR_LO
    mov r0.hi CM_BASE_ADDR_HI
    ld  r0 r0 CM_QUEUE_EXE_ID

    ## write sub task cnt to mail box
    mov MRAM_SUB_TASK_CNT    r2
    mov MRAM_CURRENT_DESCRIPTOR_ID r3

    ## get the int num & int cnt
    ld r2  r1 CM_CORE0_INT_NUM_OFFSET
    ld r3  r1 CM_CORE0_INT_CNT_OFFSET
    ld r4  r1 CM_CORE1_INT_NUM_OFFSET
    ld r5  r1 CM_CORE1_INT_CNT_OFFSET
    ld r8  r1 CM_CORE2_INT_NUM_OFFSET
    ld r13 r1 CM_CORE2_INT_CNT_OFFSET
    mov    r6 NNP_SINT_STATUS

    add r3 r3 1
    cmp.ge p0 r3 r2
    mov.p0 r3 0
    st     r3 r1 CM_CORE0_INT_CNT_OFFSET

    cmp.ne.p0 p0 r2 0
    mov.p0 r7 1
    lsl.p0 r7 r7 r0
    or.p0 r6 r7 r6
    mov.p0 NNP_SINT_STATUS r6

    add r5 r5 1
    cmp.ge p0 r5 r4
    mov.p0 r5 0
    st     r5 r1 CM_CORE1_INT_CNT_OFFSET

    cmp.ne.p0 p0 r4 0
    mov.p0 r7 0x100
    lsl.p0 r7 r7 r0
    or.p0 r6 r7 r6
    mov.p0 NNP_SINT_STATUS r6

    add r13 r13 1
    cmp.ge p0 r13 r8
    mov.p0 r13 0
    st     r13 r1 CM_CORE2_INT_CNT_OFFSET

    cmp.ne.p0 p0 r8 0
    mov.p0 r7.lo 0x0
    mov.p0 r7.hi 0x1
    return
    lsl.p0 r7 r7 r0
    or.p0 r6 r7 r6
    mov.p0 NNP_SINT_STATUS r6

    ##return
    ##nop
    ##nop
    ##nop

