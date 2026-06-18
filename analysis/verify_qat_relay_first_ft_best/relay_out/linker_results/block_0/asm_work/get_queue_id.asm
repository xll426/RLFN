#include "nnp3xx_main.h"

GET_QUEUE_ID_LABEL:

    ## read nnp_task_status reg value
    mov r9.lo CM_BASE_ADDR_LO
    mov r9.hi CM_BASE_ADDR_HI
    mov r5  NNP_TASK_STATUS
    mov r3  MRAM_TASK_PRIORITY_ADDR
    mov r1  0x1
    nop.2
    ld  r8  r9 CM_QUEUE_EXE_ID
    nop.4
    and r5  r5 0x3f
    and r0  r5 r3

    cmp.eq p0 r0 0

    mov.p0 r4 0x3f
    xor.p0 r3 r3 r4
    and.p0 r0 r5 r3

    cmp.eq p0 r0 0
    nop.2
    b.p0 GET_QUEUE_ID_ERROR
    nop
    nop
    nop

    CHECK_NNP_STATUS_BIT_PRI_LABEL:
        cmp.ge p0 r8 5
        mov.p0    r8 0
        add.p0i   r8 r8 1
        lsr r6    r0 r8
        and r2    r6 r1
        cmp.eq p0 r2 0x1
        st.p0     r8 r9 CM_QUEUE_EXE_ID
        nop
        b.p0i  CHECK_NNP_STATUS_BIT_PRI_LABEL
        nop
        nop
        nop

        return
        nop
        nop
        nop


    GET_QUEUE_ID_ERROR:

        mov r10 QUEUE_ID_ERROR
        mov MRAM_ASM_ERROR_ID r10
        cu.wo.extevent3
        return
        nop
        nop
        nop


