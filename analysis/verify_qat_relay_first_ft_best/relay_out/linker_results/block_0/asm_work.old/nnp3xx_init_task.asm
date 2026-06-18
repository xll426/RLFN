NNP3xx_INIT_TASK_LABEL:
    mov r0  0
    mov r1  0
    mov r2  0
    mov r3  0
    mov r4  0
    mov r5  0
    mov r6  0
    mov r7  0
    mov r8  0
    mov r9  0
    mov r10 0
    mov r11 0
    mov r12 0
    mov r13 0
    mov r14.lo 0x3ffc
    mov r14.hi 0x10
    mov r15 0


    ## initial queue external weight address compare enable
    mov r0  0
    mov r1.lo CM_BASE_ADDR_LO
    mov r1.hi CM_BASE_ADDR_HI
    st  r0  r1 CM_QUEUE_EXE_WEIGHT_ADDR_CMP_EN

    ## get the queue base cm addr
    mov r7.lo  CM_BASE_ADDR_LO
    mov r7.hi  CM_BASE_ADDR_HI
    mov r6     QUEUE0_CM_BASE
    add r0 r7  r6
    mov r6     QUEUE1_CM_BASE
    add r1 r7  r6
    mov r6     QUEUE2_CM_BASE
    add r2 r7  r6
    mov r6     QUEUE3_CM_BASE
    add r3 r7  r6
    mov r6     QUEUE4_CM_BASE
    add r4 r7  r6
    mov r6     QUEUE5_CM_BASE
    add r5 r7  r6
    add r6 r7  CM_QUEUE_ID_KEEP
    add r7 r7  CM_QUEUE_EXE_ID

    ## set queue_pdma_en = 1 for the first time after nnp3xx boot
    mov r8  1
    mov r9  0

    st  r8  r0 CM_QUEUE_PDMA_EN_OFFSET
    st  r8  r1 CM_QUEUE_PDMA_EN_OFFSET
    st  r8  r2 CM_QUEUE_PDMA_EN_OFFSET
    st  r8  r3 CM_QUEUE_PDMA_EN_OFFSET
    st  r8  r4 CM_QUEUE_PDMA_EN_OFFSET
    st  r8  r5 CM_QUEUE_PDMA_EN_OFFSET
    st  r9  r6 0
    mov r9  -1
    st  r9  r7 0


    mov r8  MRAM_QUEUE0_START_ADDR
    mov r9  MRAM_QUEUE1_START_ADDR
    mov r10 MRAM_QUEUE2_START_ADDR
    mov r11 MRAM_QUEUE3_START_ADDR
    mov r12 MRAM_QUEUE4_START_ADDR
    mov r13 MRAM_QUEUE5_START_ADDR

    st  r8  r0 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st  r9  r1 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st  r10 r2 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st  r11 r3 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st  r12 r4 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st  r13 r5 CM_DESCRIPTOR_EXT_ADDR_OFFSET

    mov r8  MRAM_QUEUE0_START_ADDR_HI
    mov r9  MRAM_QUEUE1_START_ADDR_HI
    mov r10 MRAM_QUEUE2_START_ADDR_HI
    mov r11 MRAM_QUEUE3_START_ADDR_HI
    mov r12 MRAM_QUEUE4_START_ADDR_HI
    mov r13 MRAM_QUEUE5_START_ADDR_HI

    st  r8  r0 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    st  r9  r1 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    st  r10 r2 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    return
    st  r11 r3 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    st  r12 r4 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    st  r13 r5 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
