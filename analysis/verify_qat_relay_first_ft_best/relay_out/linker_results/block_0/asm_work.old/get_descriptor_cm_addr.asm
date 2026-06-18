GET_DESCRIPTOR_CM_ADDR_LABEL:

    ## get the exe id
    mov r0.lo CM_BASE_ADDR_LO
    mov r0.hi CM_BASE_ADDR_HI
    ld  r0 r0 CM_QUEUE_EXE_ID
    nop.4

    mov.p0 r4 0x3f
    mov.p0 r5 0x1
    lsl.p0 r5 r5 r0
    xor.p0 r4 r4 r5
    mov.p0 NNP_TASK_STATUS_MASK r4

    ## get the cm descriptor base
    cmp.eq p0 r0 0
    mov.p0 r5 QUEUE0_CM_BASE
    cmp.eq p0 r0 1
    mov.p0 r5 QUEUE1_CM_BASE
    cmp.eq p0 r0 2
    mov.p0 r5 QUEUE2_CM_BASE
    cmp.eq p0 r0 3
    mov.p0 r5 QUEUE3_CM_BASE
    cmp.eq p0 r0 4
    mov.p0 r5 QUEUE4_CM_BASE
    cmp.eq p0 r0 5
    mov.p0 r5 QUEUE5_CM_BASE

    mov r1.lo CM_BASE_ADDR_LO
    mov r1.hi CM_BASE_ADDR_HI
    add r1 r1 r5

    mov r0.lo CM_BASE_ADDR_LO
    mov r0.hi CM_BASE_ADDR_HI
    st  r1 r0 CM_QUEUE_CM_ADDR

    return
    nop
    nop
    nop
