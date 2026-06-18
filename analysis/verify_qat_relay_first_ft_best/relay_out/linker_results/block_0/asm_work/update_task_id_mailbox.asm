UPDATE_DESCRIPTOR_ID_MAILBOX_LABEL:

    ## get the exe id
    mov r0.lo CM_BASE_ADDR_LO
    mov r0.hi CM_BASE_ADDR_HI

    ## get the task info
    ld r7  r1  CM_TASK_COMMON_INFO3_OFFSET
    ld r6  r1  CM_TASK_COMMON_INFO2_OFFSET
    ld r5  r1  CM_TASK_COMMON_INFO1_OFFSET
    ld r4  r1  CM_TASK_COMMON_INFO0_OFFSET
    ld  r0 r0 CM_QUEUE_EXE_ID
    ## write the task to mailbox
    mov    MRAM_TASK_COMMON_INFO3 r7
    mov    MRAM_TASK_COMMON_INFO2 r6
    mov    MRAM_TASK_COMMON_INFO1 r5
    mov    MRAM_TASK_COMMON_INFO0 r4
    
    ## get the task info
    ld r2  r1  CM_DESCRIPTOR_ID_OFFSET
    ld r3  r1  CM_DESCRIPTOR_EXT_ADDR_OFFSET
    ld r4  r1  CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    nop
    ## write the task to mailbox
    cmp.eq p0 r0 0
    mov.p0    MRAM_INPUT_QUEUE0_DESCRIPTOR_ID r2
    mov.p0    MRAM_INPUT_QUEUE0_ADDR     r3
    mov.p0    MRAM_INPUT_QUEUE0_ADDR_HI  r4

    cmp.eq p0 r0 1
    mov.p0    MRAM_INPUT_QUEUE1_DESCRIPTOR_ID r2
    mov.p0    MRAM_INPUT_QUEUE1_ADDR     r3
    mov.p0    MRAM_INPUT_QUEUE1_ADDR_HI  r4

    cmp.eq p0 r0 2
    mov.p0    MRAM_INPUT_QUEUE2_DESCRIPTOR_ID r2
    mov.p0    MRAM_INPUT_QUEUE2_ADDR     r3
    mov.p0    MRAM_INPUT_QUEUE2_ADDR_HI  r4

    cmp.eq p0 r0 3
    mov.p0    MRAM_INPUT_QUEUE3_DESCRIPTOR_ID r2
    mov.p0    MRAM_INPUT_QUEUE3_ADDR     r3
    mov.p0    MRAM_INPUT_QUEUE3_ADDR_HI  r4

    cmp.eq p0 r0 4
    mov.p0    MRAM_INPUT_QUEUE4_DESCRIPTOR_ID r2
    mov.p0    MRAM_INPUT_QUEUE4_ADDR     r3
    mov.p0    MRAM_INPUT_QUEUE4_ADDR_HI  r4

    cmp.eq p0 r0 5
    mov.p0    MRAM_INPUT_QUEUE5_DESCRIPTOR_ID r2
    mov.p0    MRAM_INPUT_QUEUE5_ADDR     r3
    mov.p0    MRAM_INPUT_QUEUE5_ADDR_HI  r4

    return
    nop
    nop
    nop
