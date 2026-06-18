#include "nnp3xx_main.h"

NNP3xx_RUN_TASK_LABEL:
WAIT_ON_MBOX0_TASK_LABEL :
    mov r9 0
    ### close nnp_clk
    mov NNP_CLK_EN r9
    mov r9 0xf
    mov r10 0
    mov PE64_CLK_EN r10
    ### close pe_clk
    mov PE_CLK_EN r10
    cu.wo.mbox0
    #### open nnp_clk
    mov NNP_CLK_EN r9

    mov r10.lo CM_BASE_ADDR_LO
    mov r10.hi CM_BASE_ADDR_HI
    ld  r0  r10 CM_QUEUE_ID_KEEP
    nop.4
    cmp.eq p0 r0 0
    nop.2
    bl.p0 GET_QUEUE_ID_LABEL
    nop
    nop
    nop

    ## config the nnp_status mask
    ## update cm descirptor base addr to r1
    bl.p0 GET_DESCRIPTOR_CM_ADDR_LABEL
    nop
    nop
    nop

    ## update descript ext addr from mailbox
    ld  r0 r1 CM_QUEUE_PDMA_EN_OFFSET
    mov r4    MRAM_UPDATE_CONFIG_REG
    nop.3
    cmp.eq p0 r0 1
    nop.2
    b.p0i   GET_MODEL_ENTRY_PRE_LABEL
    nop
    nop
    nop

    and r4 r4 r0
    and r4 r4 1
    cmp.eq p1 r4 1
    nop.2

    bl.p1 UPDATE_MAILBOX_CONFIG_REG
    nop
    nop
    nop

    ## config pdma : move descriptor from sram to cm
    ld  r2 r1 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    mov r3 NNP_DESCRIPTOR_128BIT_LEN
    mov r4.lo CM_BASE_ADDR_LO
    mov r4.hi CM_BASE_ADDR_HI
    sub r0 r1 r4
    lsr    r0 r0 4
    ld  r4 r1 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    mov.p0 PDMA_START_LINE  r0
    mov r0 0x5
    mov.p0 PDMA_DES_SEL     r0
    mov r0 1
    mov.p0 PDMA_UB_CU       r0
    mov.p0 PDMA_EXT_ADDR    r2
    mov.p0 PDMA_TRAN_LEN    r3
    mov.p0 PDMA_EXT_ADDR_HI r4
    mov.p0 PDMA_START       r0

    cu.wo.pdma.p0
    mov  r2  p0
    ## pdma qos
    ld.p0  r0  r1  CM_PDMA_BUS_CTRL_OFFSET
    nop.3
    mov     r3  0
    lsr.p0  r3  r0  12
    and.p0  r3  r3  0x1
    and     r3  r3  r2
    mov  p0  r3
    ## qos
    and.p0  r3  r0  0xf
    ## prot
    and.p0  r4  r0  0x70
    lsl.p0  r4  r4  4
    or.p0   r3  r3  r4
    ## cache
    mov.p0  r4  0xf00
    and.p0  r4  r0  r4
    lsr.p0  r4  r4  4
    or.p0   r3  r3  r4
    mov.p0  PDMA_QOS         r3
    mov  p0  r2
    mov  r2  p0
    ## eidma qos
    ld.p0  r0  r1  CM_EIDMA_BUS_CTRL_OFFSET
    nop.3
    mov     r3  0
    lsr.p0  r3  r0  12
    and.p0  r3  r3  0x1
    and     r3  r3  r2
    mov  p0  r3
    ## qos
    and.p0  r3  r0  0xf
    ## prot
    and.p0  r4  r0  0x70
    or.p0   r3  r3  r4
    ## cache
    mov.p0  r4  0xf00
    and.p0  r4  r0  r4
    lsr.p0  r4  r4  1
    or.p0   r3  r3  r4
    lsl.p0  r3  r3  NU_INST_HEAD_BIT_NUM
    mov.p0  r4  EIDMA_PT_INFO_INST_HEAD
    or.p0   r3  r3  r4
    mov.p0  r4  0
    mov.p0 ibus r4  r3
    mov  p0  r2
    mov  r2  p0
    ## eodma qos
    ld.p0  r0  r1  CM_EODMA_BUS_CTRL_OFFSET
    nop.3
    mov     r3  0
    lsr.p0  r3  r0  12
    and.p0  r3  r3  0x1
    and     r3  r3  r2
    mov  p0  r3
    ## qos
    and.p0  r3  r0  0xf
    ## prot
    and.p0  r4  r0  0x70
    or.p0   r3  r3  r4
    ## cache
    mov.p0  r4  0xf00
    and.p0  r4  r0  r4
    lsr.p0  r4  r4  1
    or.p0   r3  r3  r4
    lsl.p0  r3  r3  NU_INST_HEAD_BIT_NUM
    mov.p0  r4  EODMA_PT_INFO_INST_HEAD
    or.p0   r3  r3  r4
    mov.p0  r4  0
    mov.p0 ibus r4  r3
    mov  p0  r2
    mov  r2  p0
    ## ewdma qos
    ld.p0  r0  r1  CM_EWDMA_BUS_CTRL_OFFSET
    nop.3
    mov     r3  0
    lsr.p0  r3  r0  12
    and.p0  r3  r3  0x1
    and     r3  r3  r2
    mov  p0  r3
    ## qos
    and.p0  r3  r0  0xf
    ## prot
    and.p0  r4  r0  0x70
    or.p0   r3  r3  r4
    ## cache
    mov.p0  r4  0xf00
    and.p0  r4  r0  r4
    lsr.p0  r4  r4  1
    or.p0   r3  r3  r4
    lsl.p0  r3  r3  NU_INST_HEAD_BIT_NUM
    mov.p0  r4  EWDMA_PT_INFO_INST_HEAD
    or.p0   r3  r3  r4
    mov.p0  r4  0
    mov.p0 ibus r4  r3
    mov  p0  r2
    mov  r2  p0
    ## ebdma qos
    ld.p0  r0  r1  CM_EBDMA_BUS_CTRL_OFFSET
    nop.3
    mov     r3  0
    lsr.p0  r3  r0  12
    and.p0  r3  r3  0x1
    and     r3  r3  r2
    mov  p0  r3
    ## qos
    and.p0  r3  r0  0xf
    ## prot
    and.p0  r4  r0  0x70
    or.p0   r3  r3  r4
    ## cache
    mov.p0  r4  0xf00
    and.p0  r4  r0  r4
    lsr.p0  r4  r4  1
    or.p0   r3  r3  r4
    lsl.p0  r3  r3  NU_INST_HEAD_BIT_NUM
    mov.p0  r4  EBDMA_PT_INFO_INST_HEAD
    or.p0   r3  r3  r4
    mov.p0  r4  0
    mov.p0 ibus r4  r3
    mov  p0  r2

    ld   r3  r1  CM_THE_SAME_MODEL_EN_OFFSET
    mov  r2  p0
    mov  r0.lo  CM_BASE_ADDR_LO
    mov  r0.hi  CM_BASE_ADDR_HI
    nop.2
    and  r3  r3  0x1
    cmp.eq p0 r3 0
    mov  r4  p0
    and  r4  r2  r4
    cmp.eq p0 r4 1
    mov  r3  0
    st.p0   r3  r0  CM_QUEUE_EXE_WEIGHT_ADDR_CMP_EN
    mov  p0  r2

    ## initial task param
    ld     r3  r1 CM_ADDR_MODE_OFFSET
    ld     r9  r1 CM_DATA_IN_ADDR0_OFFSET
    ld     r10 r1 CM_DATA_IN_ADDR0_HI_OFFSET
    mov.p0 r0 0
    mov    r2 p0
    lsr    r4 r3 4
    and    r4 r4 0x1
    cmp.eq p0 r4 1
    st.p0  r9  r1  CM_DATA_IN_ADDR_PTR_OFFSET
    st.p0  r10 r1  CM_DATA_IN_ADDR_PTR_HI_OFFSET
    mov.p0 CU_EXT_ADDR_HI r10
    ld.nmi.p0 r11 r9  0
    add.p0 r9 r9  4
    addc.p0 r10 r10 0
    mov.p0 CU_EXT_ADDR_HI r10
    ld.nmi.p0 r12 r9  0

    st  r0  r1 CM_QUEUE_PDMA_EN_OFFSET
    st  r0  r1 CM_TASK_CNT_OFFSET
    st  r0  r1 CM_DATA_IN_BUF_CNT_OFFSET
    st  r0  r1 CM_DATA_OUT_BUF_CNT_OFFSET

    st.p0i r9  r1  CM_DATA_IN_ADDR_OFFSET
    st.p0i r10 r1  CM_DATA_IN_ADDR_HI_OFFSET
    st.p0  r11 r1  CM_DATA_IN_ADDR_OFFSET
    st.p0  r12 r1  CM_DATA_IN_ADDR_HI_OFFSET
    ## st.p0  r9  r1  CM_DATA_IN_ADDR_PTR_OFFSET
    ## st.p0  r10 r1  CM_DATA_IN_ADDR_PTR_HI_OFFSET

    ld     r9  r1 CM_DATA_OUT_ADDR0_OFFSET
    ld     r10 r1 CM_DATA_OUT_ADDR0_HI_OFFSET
    lsr    r5 r3 5
    and    r5 r5 0x1
    cmp.eq p0 r5  1
    st.p0  r9  r1  CM_DATA_OUT_ADDR_PTR_OFFSET
    st.p0  r10 r1  CM_DATA_OUT_ADDR_PTR_HI_OFFSET
    mov.p0 CU_EXT_ADDR_HI r10
    ld.nmi.p0 r11 r9  0
    add.p0 r9 r9  4
    addc.p0 r10 r10 0
    mov.p0 CU_EXT_ADDR_HI r10
    ld.nmi.p0 r12 r9  0

    st  r0  r1 CM_RD_FINISH_CNT_OFFSET
    st  r0  r1 CM_TASK_DONE_CNT_OFFSET
    st  r0  r1 CM_CORE0_INT_CNT_OFFSET
    st  r0  r1 CM_CORE1_INT_CNT_OFFSET
    st  r0  r1 CM_CORE2_INT_CNT_OFFSET

    st.p0i r9  r1  CM_DATA_OUT_ADDR_OFFSET
    st.p0i r10 r1  CM_DATA_OUT_ADDR_HI_OFFSET
    st.p0  r11 r1  CM_DATA_OUT_ADDR_OFFSET
    st.p0  r12 r1  CM_DATA_OUT_ADDR_HI_OFFSET
    ## st.p0  r9  r1  CM_DATA_OUT_ADDR_PTR_OFFSET
    ## st.p0  r10 r1  CM_DATA_OUT_ADDR_PTR_HI_OFFSET


    ld     r3 r1  CM_BATCH_EN_OFFSET
    ld     r4 r1  CM_BATCH_NUM0_OFFSET
    ld     r6 r1  CM_DATA_MID_ADDR0_OFFSET
    ld     r9 r1  CM_DATA_MID_ADDR0_HI_OFFSET
    mov    r8.lo 0xffff
    mov    r8.hi 0x0
    lsr    r3 r3 8
    and    r5 r3 0x1
    cmp.eq p0 r5 0
    mov.p0i CU_EXT_ADDR_HI r9
    ld.nmi.p0i r7 r6 0
    mov.p0     r7 r6
    mov.p0     r10 r9
    add.p0i    r6 r6 4
    addc.p0i r9 r9 0
    mov.p0i CU_EXT_ADDR_HI r9
    ld.nmi.p0i r10 r6 0
    and.p0i    r4 r4 r8
    mov.p0     r4 1
    st     r4  r1  CM_BATCH_NUM_OFFSET
    st     r7  r1  CM_DATA_MID_ADDR_OFFSET
    st     r10 r1  CM_DATA_MID_ADDR_HI_OFFSET

    mov p0 r2

    ## update descriptor sram addr
    ## if descriptor_pdma_en =1 , then update descriptor
    ## when wrap_en = 1 , descriptor = init_addr , else += descriptor_len
    mov r3 p0
    ld.p0  r2 r1 CM_TASK_WRAP_EN_OFFSET
    mov.p0i  r2 0

    ##+= descriptor_len
    ld.p0  r5 r1 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    ld.p0  r6 r1 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET
    nop.2
    mov.p0 r4 NNP_DESCRIPTOR_CM_8LEN
    add.p0  r5 r5 r4
    addc.p0 r6 r6 0
    st.p0  r5 r1 CM_DESCRIPTOR_EXT_ADDR_OFFSET
    st.p0  r6 r1 CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET

    ## wrap_en =1 function
    cmp.eq p0 r2 1
    mov r4 p0
    and r3 r3 r4
    cmp.eq p0 r3 1
    nop.2
    bl.p0   GET_DESCRIPTOR_EXT_ADDR_LABEL
    nop
    nop
    nop

GET_MODEL_ENTRY_PRE_LABEL:
    ## get the model asm entry
    mov r10.lo CM_BASE_ADDR_LO
    mov r10.hi CM_BASE_ADDR_HI
    ld  r0  r10 CM_QUEUE_ID_KEEP
    nop.4
    cmp.eq p0 r0 0
    mov   r0  1
    st.p0 r0 r10 CM_QUEUE_ID_KEEP

RUN_ONE_TASK_LABEL:
    ## update queue type diff
    mov  r0.lo CM_BASE_ADDR_LO
    mov  r0.hi CM_BASE_ADDR_HI
    ld   r2  r0 CM_QUEUE_EXE_WEIGHT_ADDR_CMP_EN
    ld   r11 r1 CM_WEIGHT_IN_ADDR_OFFSET
    ld   r10 r1 CM_NNP_CODE_SOC_ADDR
    ld   r12 r0 CM_QUEUE_EXE_WEIGHT_ADDR
    ld   r3  r0 CM_QUEUE_EXE_NNP_HEX_ADDR
    nop

    cmp.eq p3 r2  0
    cmp.ne p2 r2  0
    cmp.ne p0 r11 r12
    cmp.ne p1 r10 r3
    st   r11  r0 CM_QUEUE_EXE_WEIGHT_ADDR
    st   r10  r0 CM_QUEUE_EXE_NNP_HEX_ADDR

    ld   r11 r1 CM_WEIGHT_IN_ADDR_HI_OFFSET
    ld   r10 r1 CM_NNP_CODE_SOC_ADDR_HI
    ld   r12 r0 CM_QUEUE_EXE_WEIGHT_ADDR_HI
    ld   r3  r0 CM_QUEUE_EXE_NNP_HEX_ADDR_HI
    mov  r13  p0
    mov  r4   p1
    nop
    cmp.ne p4 r11 r12
    cmp.ne p5 r10 r3
    mov  r5   p4
    mov  r7   p5
    or   r13  r13 r5
    or   r4   r4  r7
    mov  p0   r13
    mov  p1   r4
    st   r11  r0 CM_QUEUE_EXE_WEIGHT_ADDR_HI
    st   r10  r0 CM_QUEUE_EXE_NNP_HEX_ADDR_HI

    mov  r5   p3
    mov  r7   p2
    mov  r13  p0
    mov  r4   p1
    cmp.ne p2 r13 r4
    mov  r6   p2
    and  r6   r6 r7
    cmp.eq p2 r6 1
    or   r5   r5 r13
    cmp.eq p0 r5 1
    st   r5   r0 CM_QUEUE_TYPE_DIFF

    b.p2 GET_NNP_HEX_ERROR
    nop
    nop
    nop
    bl.p0 GET_MODEL_ENTRY_LABEL
    nop
    nop
    nop

    ## ewdma ext_base_addr
    ld   r11 r1 CM_WEIGHT_IN_ADDR_OFFSET
    mov  r12.lo EWDMA_BASE_ADDR_INST_HEAD_LO
    mov  r12.hi EWDMA_BASE_ADDR_INST_HEAD_HI
    mov  r10.lo EBDMA_BASE_ADDR_INST_HEAD_LO
    mov  r10.hi EBDMA_BASE_ADDR_INST_HEAD_HI
    mov  ibus r11 r12
    mov  ibus r11 r10
    ld   r11 r1 CM_WEIGHT_IN_ADDR_HI_OFFSET
    mov  r12.lo EWDMA_BASE_ADDR_HI_INST_HEAD_LO
    mov  r10.lo EBDMA_BASE_ADDR_HI_INST_HEAD_LO
    nop.2
    mov  ibus r11 r12
    mov  ibus r11 r10

    ld   r9  r1 CM_CYC_STAT_EN_OFFSET
    ## backup r1 and r15 before entering model main asm
    mov  r2.lo HEAP_CM_BASE_LOW
    mov  r2.hi HEAP_CM_BASE_HIGH
    st   r1  r2 R1_BACK
    st   r15 r2 R15_BACK
    ## enable nnp_cyc_cnt_en for test
    lsr  r9  r9 4
    and  r9  r9 0x3
    cmp.ge p0  r9 0x1
    mov  r0  0
    mov.p0  mbox1.s2 r0
    mov  r2  1
    mov.p0  mbox1.s2 r2
    ## enter model main asm
    blx lr
    mov  r0.lo CM_BASE_ADDR_LO
    mov  r0.hi CM_BASE_ADDR_HI
    st   r2  r0 CM_QUEUE_EXE_WEIGHT_ADDR_CMP_EN


RUN_TASK_POST_HANDLE_LABEL :
    ## copy nnp_cyc_cnt to mbox ram for test
    mov r4 mbox1.s1
    mov r0 mbox1.s0
    mov r2 mbox1.s1
    nop.4
    cmp.ne p0 r4 r2
    mov.p0 r0 0
    mov mbox5.s0 r0
    mov mbox5.s1 r2
    ## recover r1 and r15 after model main asm
    mov  r2.lo HEAP_CM_BASE_LOW
    mov  r2.hi HEAP_CM_BASE_HIGH
    ld   r1  r2 R1_BACK
    ld   r15 r2 R15_BACK

    ## clear queue type diff
    mov  r2  0
    mov  r0.lo CM_BASE_ADDR_LO
    mov  r0.hi CM_BASE_ADDR_HI
    st   r2   r0 CM_QUEUE_TYPE_DIFF

    ## update data_in_addr
    ## update data_in_buf cnt
    ld   r2  r1  CM_ADDR_MODE_OFFSET
    nop.5
    lsr  r3  r2  4
    lsr  r4  r2  5
    and  r3  r3  0x1
    and  r4  r4  0x1
    cmp.eq p2  r3 1
    nop.2
    bl.p2  UPDATE_DATA_IN_ADDR_MODE1
    nop
    nop
    nop

    bl.p2i UPDATE_DATA_IN_ADDR_MODE0
    nop
    nop
    nop



    ## update data_out_addr
    ## update data_out_buf cnt
    cmp.eq p2  r4 1
    nop.2
    bl.p2  UPDATE_DATA_OUT_ADDR_MODE1
    nop
    nop
    nop

    bl.p2i UPDATE_DATA_OUT_ADDR_MODE0
    nop
    nop
    nop

    ## update batch_num
    bl UPDATE_BATCH_NUM
    nop
    nop
    nop


    ld r2 r1 CM_TASK_NUM_OFFSET
    ld r3 r1 CM_TASK_CNT_OFFSET
    ld r5 r1 CM_RD_FINISH_NUM_OFFSET
    ld r6 r1 CM_RD_FINISH_CNT_OFFSET
    ld r7 r1 CM_TASK_DONE_NUM_OFFSET
    ld r8 r1 CM_TASK_DONE_CNT_OFFSET
    mov  r0.lo CM_BASE_ADDR_LO
    mov  r0.hi CM_BASE_ADDR_HI
    ld  r9   r0 CM_QUEUE_EXE_ID

    ## gen rd_finish to bufm
    add r6 r6 1
    cmp.ge p0 r6 r5
    mov.p0 r6 0
    mov r10 p0
    st  r6 r1 CM_RD_FINISH_CNT_OFFSET

    ## gen task done to bufm
    add r8 r8 1
    cmp.ge p0 r8 r7
    mov.p0 r8 0
    mov r11 p0
    st  r8 r1 CM_TASK_DONE_CNT_OFFSET
    eodma.ub.cu
    cu.wo.eodma

    mov r8 NNP_TASK_MODE
    cmp.eq p0 r10 1
    cmp.ne.p0 p0 r5 0
    mov r0 1
    lsl r0 r0 r9
    mov.p0 NNP_TASK_RD_FINISH r0
    and r8 r8 r0
    mov.p0 NNP_INPUT_QUEUE_TASK_NUM_SUB r8

    cmp.eq p0 r11 1
    cmp.ne.p0 p0 r7 0
    mov.p0 NNP_TASK_DONE r0


    ## is the descriptor finish
    add r3 r3 1
    cmp.ge p0 r3 r2
    mov.p0 r0 1
    st.p0  r0 r1 CM_QUEUE_PDMA_EN_OFFSET
    st     r3 r1 CM_TASK_CNT_OFFSET
    mov.p0 r3 0
    ## clear the queue id keep
    mov  r0.lo CM_BASE_ADDR_LO
    mov  r0.hi CM_BASE_ADDR_HI
    st.p0  r3    r0 CM_QUEUE_ID_KEEP

    ## clear the nnp status mask
    mov.p0 NNP_TASK_STATUS_MASK r3

    ## update input queue task id to mailbox
    bl.p0 UPDATE_DESCRIPTOR_ID_MAILBOX_LABEL
    nop
    nop
    nop

    bl IRQ_TASK_STATUS_LABEL
    nop
    nop
    nop

    ## r10 r11 reserved
    or  r10   r10 r11
    cmp.eq p0 r10 1
    nop.2
    b.p0  WAIT_ON_MBOX0_TASK_LABEL
    b.p0i RUN_ONE_TASK_LABEL
    nop
    nop
    nop
