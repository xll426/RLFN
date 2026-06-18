GET_MODEL_ENTRY_LABEL:

    ld  r2  r1  CM_NNP_CODE_SOC_ADDR
    ld  r12 r1  CM_NNP_CODE_SOC_ADDR_HI
    mov r3  MRAM_PM_START_LINE_ADDR
    ld  r5  r1  CM_NNP_CODE_TRAN_LENS

    mov  r8                0x4
    mov  r9                1
    mov  PDMA_DES_SEL      r8
    mov  PDMA_UB_CU        r9
    mov  PDMA_EXT_ADDR     r2
    mov  PDMA_START_LINE   r3
    mov  PDMA_TRAN_LEN     r5
    mov  PDMA_EXT_ADDR_HI  r12
    mov  PDMA_START        r9
    lsl  r15 r3 2
    cu.wo.pdma
    nop
    return
    nop
    nop
    nop


GET_NNP_HEX_ERROR:
    mov r13 WEIGHT_HEX_ERROR
    mov MRAM_ASM_ERROR_ID r13
    cu.wo.extevent3
    return
    nop
    nop
    nop
