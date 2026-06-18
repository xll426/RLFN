UPDATE_DATA_IN_ADDR_MODE0:
    ld   r9  r1 CM_DATA_IN_BUF_CNT_OFFSET
    ld   r8  r1 CM_DATA_IN_BUF_NUM_OFFSET
    ld   r12 r1 CM_DATA_IN_ADDR_INCREMENT
    nop.2

    add r9    r9 1
    cmp.ge p0 r9 r8
    mov.p0  r9    0
    ld.p0   r10   r1  CM_DATA_IN_ADDR0_OFFSET
    ld.p0i  r10   r1  CM_DATA_IN_ADDR_OFFSET
    ld.p0   r11   r1  CM_DATA_IN_ADDR0_HI_OFFSET
    ld.p0i  r11   r1  CM_DATA_IN_ADDR_HI_OFFSET
    nop.2
    st      r9    r1  CM_DATA_IN_BUF_CNT_OFFSET
    add.p0i  r10   r10 r12
    addc.p0i r11   r11 0
    st      r10   r1  CM_DATA_IN_ADDR_OFFSET
    st      r11   r1  CM_DATA_IN_ADDR_HI_OFFSET

    return
    nop
    nop
    nop


UPDATE_DATA_IN_ADDR_MODE1:
    ld   r9 r1 CM_DATA_IN_BUF_CNT_OFFSET
    ld   r8 r1 CM_DATA_IN_BUF_NUM_OFFSET
    ld   r10  r1 CM_DATA_IN_ADDR0_OFFSET
    ld   r11  r1 CM_DATA_IN_ADDR0_HI_OFFSET
    ld   r12  r1 CM_DATA_IN_ADDR_INCREMENT

    add  r9   r9 1
    cmp.ge p0 r9 r8
    mov.p0  r9   0
    mov.p0i r5   r9

    b.p0 LOAD_DATA_IN_ADDR_LABEL
    nop
    nop
    nop

    DATA_IN_ADDR_INCREMENT_LABEL:
    add  r10  r10  r12
    addc r11  r11  0
    sub  r5   r5   1
    cmp.gt p0 r5   0
    nop.2
    b.p0 DATA_IN_ADDR_INCREMENT_LABEL
    nop
    nop
    nop

    LOAD_DATA_IN_ADDR_LABEL:
    mov CU_EXT_ADDR_HI r11
    ld.nmi r7 r10  0
    nop
    st     r10 r1   CM_DATA_IN_ADDR_PTR_OFFSET
    st     r11 r1   CM_DATA_IN_ADDR_PTR_HI_OFFSET
    st     r9  r1   CM_DATA_IN_BUF_CNT_OFFSET
    st     r7  r1   CM_DATA_IN_ADDR_OFFSET
    add  r10  r10  4
    addc r11  r11  0
    mov CU_EXT_ADDR_HI r11
    ld.nmi r7 r10  0
    nop.4
    st     r7  r1   CM_DATA_IN_ADDR_HI_OFFSET
    return
    nop
    nop
    nop


UPDATE_DATA_OUT_ADDR_MODE0:
    ld   r3  r1 CM_DATA_OUT_BUF_CNT_OFFSET
    ld   r2  r1 CM_DATA_OUT_BUF_NUM_OFFSET
    ld   r5  r1 CM_DATA_OUT_ADDR_INCREMENT
    nop.2
    add  r3   r3 1
    cmp.ge p0 r3 r2

    mov.p0   r3    0
    ld.p0    r10  r1  CM_DATA_OUT_ADDR0_OFFSET
    ld.p0i   r10  r1  CM_DATA_OUT_ADDR_OFFSET
    ld.p0    r11  r1  CM_DATA_OUT_ADDR0_HI_OFFSET
    ld.p0i   r11  r1  CM_DATA_OUT_ADDR_HI_OFFSET
    nop.2
    st       r3   r1  CM_DATA_OUT_BUF_CNT_OFFSET
    add.p0i  r10  r10 r5
    addc.p0i r11   r11 0
    st       r10  r1  CM_DATA_OUT_ADDR_OFFSET
    st       r11  r1  CM_DATA_OUT_ADDR_HI_OFFSET

    return
    nop
    nop
    nop



UPDATE_DATA_OUT_ADDR_MODE1:
    ld   r3  r1 CM_DATA_OUT_BUF_CNT_OFFSET
    ld   r2  r1 CM_DATA_OUT_BUF_NUM_OFFSET
    ld   r5  r1 CM_DATA_OUT_ADDR_INCREMENT
    ld   r6  r1 CM_DATA_OUT_ADDR0_OFFSET
    ld   r7  r1 CM_DATA_OUT_ADDR0_HI_OFFSET
    
    add  r3   r3 1
    cmp.ge p0 r3 r2
    mov.p0    r3 0
    mov.p0i   r8 r3
    
    b.p0 LOAD_DATA_OUT_ADDR_LABEL
    nop
    nop
    nop

    DATA_OUT_ADDR_INCREMENT_LABEL:
    add  r6   r6  r5
    addc r7   r7   0
    sub  r8   r8  1
    cmp.gt p0 r8  0
    nop.2
    b.p0 DATA_OUT_ADDR_INCREMENT_LABEL
    nop
    nop
    nop


    LOAD_DATA_OUT_ADDR_LABEL:
    mov CU_EXT_ADDR_HI r7
    ld.nmi r11 r6 0
    nop
    st  r6   r1 CM_DATA_OUT_ADDR_PTR_OFFSET
    st  r7   r1 CM_DATA_OUT_ADDR_PTR_HI_OFFSET
    st  r3   r1 CM_DATA_OUT_BUF_CNT_OFFSET
    st  r11  r1 CM_DATA_OUT_ADDR_OFFSET
    add  r6   r6   4
    addc r7   r7   0
    mov CU_EXT_ADDR_HI r7
    ld.nmi r11 r6  0
    nop.4
    st  r11  r1 CM_DATA_OUT_ADDR_HI_OFFSET
    return
    nop
    nop
    nop


UPDATE_BATCH_NUM:
    ld     r5 r1  CM_TASK_NUM_OFFSET
    ld     r4 r1  CM_TASK_CNT_OFFSET
    ld     r8 r1  CM_BATCH_NUM0_OFFSET
    ld     r3 r1  CM_BATCH_EN_OFFSET
    nop
    sub    r5 r5 1
    add    r4 r4 1
    cmp.eq p0 r4 r5
    mov    r4 p0
    lsr    r3 r3 8
    and    r6 r3 0x1
    and    r6 r4 r6
    cmp.eq p0 r6 1
    lsr.p0 r8 r8 16
    st.p0  r8 r1  CM_BATCH_NUM_OFFSET

    return
    nop
    nop
    nop
