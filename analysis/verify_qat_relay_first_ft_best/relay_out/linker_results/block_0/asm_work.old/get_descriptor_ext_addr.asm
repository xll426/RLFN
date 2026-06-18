GET_DESCRIPTOR_EXT_ADDR_LABEL:

    mov r0.lo CM_BASE_ADDR_LO
    mov r0.hi CM_BASE_ADDR_HI
    ld  r0 r0 CM_QUEUE_EXE_ID
    nop.4

    cmp.eq p0 r0 0
    mov.p0 r2 MRAM_QUEUE0_START_ADDR
    mov.p0 r3 MRAM_QUEUE0_START_ADDR_HI

    cmp.eq p0 r0 1
    mov.p0 r2 MRAM_QUEUE1_START_ADDR
    mov.p0 r3 MRAM_QUEUE1_START_ADDR_HI

    cmp.eq p0 r0 2
    mov.p0 r2 MRAM_QUEUE2_START_ADDR
    mov.p0 r3 MRAM_QUEUE2_START_ADDR_HI

    cmp.eq p0 r0 3
    mov.p0 r2 MRAM_QUEUE3_START_ADDR
    mov.p0 r3 MRAM_QUEUE3_START_ADDR_HI

    cmp.eq p0 r0 4
    mov.p0 r2 MRAM_QUEUE4_START_ADDR
    mov.p0 r3 MRAM_QUEUE4_START_ADDR_HI

    cmp.eq p0 r0 5
    mov.p0 r2 MRAM_QUEUE5_START_ADDR
    mov.p0 r3 MRAM_QUEUE5_START_ADDR_HI
    nop
    nop
    return
    st r2  r1 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st r3  r1 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    nop















