# 1 "nnp_main.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "nnp_main.asm"
# 1 "nnp3xx_main.h" 1
# 2 "nnp_main.asm" 2

bl NNP3xx_INIT_TASK_LABEL
nop
nop
nop

bl NNP3xx_RUN_TASK_LABEL
nop
nop
nop

halt
nop


# 1 "nnp3xx_init_task.asm" 1
NNP3xx_INIT_TASK_LABEL:
    mov r0 0
    mov r1 0
    mov r2 0
    mov r3 0
    mov r4 0
    mov r5 0
    mov r6 0
    mov r7 0
    mov r8 0
    mov r9 0
    mov r10 0
    mov r11 0
    mov r12 0
    mov r13 0
    mov r14.lo 0x3ffc
    mov r14.hi 0x10
    mov r15 0


    ## initial queue external weight address compare enable
    mov r0 0
    mov r1.lo 0x0
    mov r1.hi 0x10
    st r0 r1 (32)

    ## get the queue base cm addr
    mov r7.lo 0x0
    mov r7.hi 0x10
    mov r6 (4*16)
    add r0 r7 r6
    mov r6 ((4*16) + 21*16)
    add r1 r7 r6
    mov r6 (((4*16) + 21*16) + 21*16)
    add r2 r7 r6
    mov r6 ((((4*16) + 21*16) + 21*16) + 21*16)
    add r3 r7 r6
    mov r6 (((((4*16) + 21*16) + 21*16) + 21*16) + 21*16)
    add r4 r7 r6
    mov r6 ((((((4*16) + 21*16) + 21*16) + 21*16) + 21*16) + 21*16)
    add r5 r7 r6
    add r6 r7 (8 )
    add r7 r7 (0)

    ## set queue_pdma_en = 1 for the first time after nnp3xx boot
    mov r8 1
    mov r9 0

    st r8 r0 (((15) * 4 * 4) + 0 * 4)
    st r8 r1 (((15) * 4 * 4) + 0 * 4)
    st r8 r2 (((15) * 4 * 4) + 0 * 4)
    st r8 r3 (((15) * 4 * 4) + 0 * 4)
    st r8 r4 (((15) * 4 * 4) + 0 * 4)
    st r8 r5 (((15) * 4 * 4) + 0 * 4)
    st r9 r6 0
    mov r9 -1
    st r9 r7 0


    mov r8 mbox2.s0
    mov r9 mbox2.s2
    mov r10 mbox2.s4
    mov r11 mbox2.s6
    mov r12 mbox2.s8
    mov r13 mbox2.s10

    st r8 r0 (((15) * 4 * 4) + 14 * 4)
    st r9 r1 (((15) * 4 * 4) + 14 * 4)
    st r10 r2 (((15) * 4 * 4) + 14 * 4)
    st r11 r3 (((15) * 4 * 4) + 14 * 4)
    st r12 r4 (((15) * 4 * 4) + 14 * 4)
    st r13 r5 (((15) * 4 * 4) + 14 * 4)

    mov r8 mbox2.s1
    mov r9 mbox2.s3
    mov r10 mbox2.s5
    mov r11 mbox2.s7
    mov r12 mbox2.s9
    mov r13 mbox2.s11

    st r8 r0 (((15) * 4 * 4) + 15 * 4)
    st r9 r1 (((15) * 4 * 4) + 15 * 4)
    st r10 r2 (((15) * 4 * 4) + 15 * 4)
    return
    st r11 r3 (((15) * 4 * 4) + 15 * 4)
    st r12 r4 (((15) * 4 * 4) + 15 * 4)
    st r13 r5 (((15) * 4 * 4) + 15 * 4)
# 18 "nnp_main.asm" 2
# 1 "update_mailbox_config_reg.asm" 1
UPDATE_MAILBOX_CONFIG_REG :

    mov r4 0x0
    mov mbox2.s14 r4

    mov r8.lo 0x0
    mov r8.hi 0x10
    mov r2 (4*16)
    add r2 r2 r8
    mov r3 ((4*16) + 21*16)
    add r3 r3 r8
    mov r4 (((4*16) + 21*16) + 21*16)
    add r4 r4 r8
    mov r5 ((((4*16) + 21*16) + 21*16) + 21*16)
    add r5 r5 r8
    mov r6 (((((4*16) + 21*16) + 21*16) + 21*16) + 21*16)
    add r6 r6 r8
    mov r7 ((((((4*16) + 21*16) + 21*16) + 21*16) + 21*16) + 21*16)
    add r7 r7 r8

    mov r8 mbox2.s0
    mov r9 mbox2.s2
    mov r10 mbox2.s4
    mov r11 mbox2.s6
    mov r12 mbox2.s8
    mov r13 mbox2.s10

    st r8 r2 (((15) * 4 * 4) + 14 * 4)
    st r9 r3 (((15) * 4 * 4) + 14 * 4)
    st r10 r4 (((15) * 4 * 4) + 14 * 4)
    st r11 r5 (((15) * 4 * 4) + 14 * 4)
    st r12 r6 (((15) * 4 * 4) + 14 * 4)
    st r13 r7 (((15) * 4 * 4) + 14 * 4)

    mov r8 mbox2.s1
    mov r9 mbox2.s3
    mov r10 mbox2.s5
    mov r11 mbox2.s7
    mov r12 mbox2.s9
    mov r13 mbox2.s11

    st r8 r2 (((15) * 4 * 4) + 15 * 4)
    st r9 r3 (((15) * 4 * 4) + 15 * 4)
    st r10 r4 (((15) * 4 * 4) + 15 * 4)
    return
    st r11 r5 (((15) * 4 * 4) + 15 * 4)
    st r12 r6 (((15) * 4 * 4) + 15 * 4)
    st r13 r7 (((15) * 4 * 4) + 15 * 4)
# 19 "nnp_main.asm" 2
# 1 "nnp3xx_run_task.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "nnp3xx_run_task.asm" 2

NNP3xx_RUN_TASK_LABEL:
WAIT_ON_MBOX0_TASK_LABEL :
    mov r9 0
    ### close nnp_clk
    mov ccm.s14 r9
    mov r9 0xf
    mov r10 0
    mov ccm.s16 r10
    ### close pe_clk
    mov ccm.s15 r10
    cu.wo.mbox0
    #### open nnp_clk
    mov ccm.s14 r9

    mov r10.lo 0x0
    mov r10.hi 0x10
    ld r0 r10 (8 )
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
    ld r0 r1 (((15) * 4 * 4) + 0 * 4)
    mov r4 mbox2.s14
    nop.3
    cmp.eq p0 r0 1
    nop.2
    b.p0i GET_MODEL_ENTRY_PRE_LABEL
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
    ld r2 r1 (((15) * 4 * 4) + 14 * 4)
    mov r3 15
    mov r4.lo 0x0
    mov r4.hi 0x10
    sub r0 r1 r4
    lsr r0 r0 4
    ld r4 r1 (((15) * 4 * 4) + 15 * 4)
    mov.p0 pdma.s1 r0
    mov r0 0x5
    mov.p0 pdma.s3 r0
    mov r0 1
    mov.p0 pdma.s5 r0
    mov.p0 pdma.s0 r2
    mov.p0 pdma.s2 r3
    mov.p0 pdma.s8 r4
    mov.p0 pdma.s7 r0

    cu.wo.pdma.p0
    mov r2 p0
    ## pdma qos
    ld.p0 r0 r1 (25* 4)
    nop.3
    mov r3 0
    lsr.p0 r3 r0 12
    and.p0 r3 r3 0x1
    and r3 r3 r2
    mov p0 r3
    ## qos
    and.p0 r3 r0 0xf
    ## prot
    and.p0 r4 r0 0x70
    lsl.p0 r4 r4 4
    or.p0 r3 r3 r4
    ## cache
    mov.p0 r4 0xf00
    and.p0 r4 r0 r4
    lsr.p0 r4 r4 4
    or.p0 r3 r3 r4
    mov.p0 pdma.s6 r3
    mov p0 r2
    mov r2 p0
    ## eidma qos
    ld.p0 r0 r1 (21* 4)
    nop.3
    mov r3 0
    lsr.p0 r3 r0 12
    and.p0 r3 r3 0x1
    and r3 r3 r2
    mov p0 r3
    ## qos
    and.p0 r3 r0 0xf
    ## prot
    and.p0 r4 r0 0x70
    or.p0 r3 r3 r4
    ## cache
    mov.p0 r4 0xf00
    and.p0 r4 r0 r4
    lsr.p0 r4 r4 1
    or.p0 r3 r3 r4
    lsl.p0 r3 r3 13
    mov.p0 r4 0x0863
    or.p0 r3 r3 r4
    mov.p0 r4 0
    mov.p0 ibus r4 r3
    mov p0 r2
    mov r2 p0
    ## eodma qos
    ld.p0 r0 r1 (22* 4)
    nop.3
    mov r3 0
    lsr.p0 r3 r0 12
    and.p0 r3 r3 0x1
    and r3 r3 r2
    mov p0 r3
    ## qos
    and.p0 r3 r0 0xf
    ## prot
    and.p0 r4 r0 0x70
    or.p0 r3 r3 r4
    ## cache
    mov.p0 r4 0xf00
    and.p0 r4 r0 r4
    lsr.p0 r4 r4 1
    or.p0 r3 r3 r4
    lsl.p0 r3 r3 13
    mov.p0 r4 0x08a3
    or.p0 r3 r3 r4
    mov.p0 r4 0
    mov.p0 ibus r4 r3
    mov p0 r2
    mov r2 p0
    ## ewdma qos
    ld.p0 r0 r1 (23* 4)
    nop.3
    mov r3 0
    lsr.p0 r3 r0 12
    and.p0 r3 r3 0x1
    and r3 r3 r2
    mov p0 r3
    ## qos
    and.p0 r3 r0 0xf
    ## prot
    and.p0 r4 r0 0x70
    or.p0 r3 r3 r4
    ## cache
    mov.p0 r4 0xf00
    and.p0 r4 r0 r4
    lsr.p0 r4 r4 1
    or.p0 r3 r3 r4
    lsl.p0 r3 r3 13
    mov.p0 r4 0x08d7
    or.p0 r3 r3 r4
    mov.p0 r4 0
    mov.p0 ibus r4 r3
    mov p0 r2
    mov r2 p0
    ## ebdma qos
    ld.p0 r0 r1 (24* 4)
    nop.3
    mov r3 0
    lsr.p0 r3 r0 12
    and.p0 r3 r3 0x1
    and r3 r3 r2
    mov p0 r3
    ## qos
    and.p0 r3 r0 0xf
    ## prot
    and.p0 r4 r0 0x70
    or.p0 r3 r3 r4
    ## cache
    mov.p0 r4 0xf00
    and.p0 r4 r0 r4
    lsr.p0 r4 r4 1
    or.p0 r3 r3 r4
    lsl.p0 r3 r3 13
    mov.p0 r4 0x1017
    or.p0 r3 r3 r4
    mov.p0 r4 0
    mov.p0 ibus r4 r3
    mov p0 r2

    ld r3 r1 (2 * 4)
    mov r2 p0
    mov r0.lo 0x0
    mov r0.hi 0x10
    nop.2
    and r3 r3 0x1
    cmp.eq p0 r3 0
    mov r4 p0
    and r4 r2 r4
    cmp.eq p0 r4 1
    mov r3 0
    st.p0 r3 r0 (32)
    mov p0 r2

    ## initial task param
    ld r3 r1 (2 * 4)
    ld r9 r1 (3 * 4)
    ld r10 r1 (4 * 4)
    mov.p0 r0 0
    mov r2 p0
    lsr r4 r3 4
    and r4 r4 0x1
    cmp.eq p0 r4 1
    st.p0 r9 r1 (((15) * 4 * 4) + 18 * 4)
    st.p0 r10 r1 (((15) * 4 * 4) + 19 * 4)
    mov.p0 mbox0.s28 r10
    ld.nmi.p0 r11 r9 0
    add.p0 r9 r9 4
    addc.p0 r10 r10 0
    mov.p0 mbox0.s28 r10
    ld.nmi.p0 r12 r9 0

    st r0 r1 (((15) * 4 * 4) + 0 * 4)
    st r0 r1 (((15) * 4 * 4) + 1 * 4)
    st r0 r1 (((15) * 4 * 4) + 2 * 4)
    st r0 r1 (((15) * 4 * 4) + 3 * 4)

    st.p0i r9 r1 (((15) * 4 * 4) + 4 * 4)
    st.p0i r10 r1 (((15) * 4 * 4) + 5 * 4)
    st.p0 r11 r1 (((15) * 4 * 4) + 4 * 4)
    st.p0 r12 r1 (((15) * 4 * 4) + 5 * 4)
    ## st.p0 r9 r1 (((15) * 4 * 4) + 18 * 4)
    ## st.p0 r10 r1 (((15) * 4 * 4) + 19 * 4)

    ld r9 r1 (7 * 4)
    ld r10 r1 (8 * 4)
    lsr r5 r3 5
    and r5 r5 0x1
    cmp.eq p0 r5 1
    st.p0 r9 r1 (((15) * 4 * 4) + 20 * 4)
    st.p0 r10 r1 (((15) * 4 * 4) + 21 * 4)
    mov.p0 mbox0.s28 r10
    ld.nmi.p0 r11 r9 0
    add.p0 r9 r9 4
    addc.p0 r10 r10 0
    mov.p0 mbox0.s28 r10
    ld.nmi.p0 r12 r9 0

    st r0 r1 (((15) * 4 * 4) + 8 * 4)
    st r0 r1 (((15) * 4 * 4) + 9 * 4)
    st r0 r1 (((15) * 4 * 4) + 10 * 4)
    st r0 r1 (((15) * 4 * 4) + 11 * 4)
    st r0 r1 (((15) * 4 * 4) + 12 * 4)

    st.p0i r9 r1 (((15) * 4 * 4) + 6 * 4)
    st.p0i r10 r1 (((15) * 4 * 4) + 7 * 4)
    st.p0 r11 r1 (((15) * 4 * 4) + 6 * 4)
    st.p0 r12 r1 (((15) * 4 * 4) + 7 * 4)
    ## st.p0 r9 r1 (((15) * 4 * 4) + 20 * 4)
    ## st.p0 r10 r1 (((15) * 4 * 4) + 21 * 4)


    ld r3 r1 (2 * 4)
    ld r4 r1 (33* 4)
    ld r6 r1 (26* 4)
    ld r9 r1 (27* 4)
    mov r8.lo 0xffff
    mov r8.hi 0x0
    lsr r3 r3 8
    and r5 r3 0x1
    cmp.eq p0 r5 0
    mov.p0i mbox0.s28 r9
    ld.nmi.p0i r7 r6 0
    mov.p0 r7 r6
    mov.p0 r10 r9
    add.p0i r6 r6 4
    addc.p0i r9 r9 0
    mov.p0i mbox0.s28 r9
    ld.nmi.p0i r10 r6 0
    and.p0i r4 r4 r8
    mov.p0 r4 1
    st r4 r1 (((15) * 4 * 4) + 13 * 4)
    st r7 r1 (((15) * 4 * 4) + 16 * 4)
    st r10 r1 (((15) * 4 * 4) + 17 * 4)

    mov p0 r2

    ## update descriptor sram addr
    ## if descriptor_pdma_en =1 , then update descriptor
    ## when wrap_en = 1 , descriptor = init_addr , else += descriptor_len
    mov r3 p0
    ld.p0 r2 r1 (32* 4)
    mov.p0i r2 0

    ##+= descriptor_len
    ld.p0 r5 r1 (((15) * 4 * 4) + 14 * 4)
    ld.p0 r6 r1 (((15) * 4 * 4) + 15 * 4)
    nop.2
    mov.p0 r4 (15 * 16)
    add.p0 r5 r5 r4
    addc.p0 r6 r6 0
    st.p0 r5 r1 (((15) * 4 * 4) + 14 * 4)
    st.p0 r6 r1 (((15) * 4 * 4) + 15 * 4)

    ## wrap_en =1 function
    cmp.eq p0 r2 1
    mov r4 p0
    and r3 r3 r4
    cmp.eq p0 r3 1
    nop.2
    bl.p0 GET_DESCRIPTOR_EXT_ADDR_LABEL
    nop
    nop
    nop

GET_MODEL_ENTRY_PRE_LABEL:
    ## get the model asm entry
    mov r10.lo 0x0
    mov r10.hi 0x10
    ld r0 r10 (8 )
    nop.4
    cmp.eq p0 r0 0
    mov r0 1
    st.p0 r0 r10 (8 )

RUN_ONE_TASK_LABEL:
    ## update queue type diff
    mov r0.lo 0x0
    mov r0.hi 0x10
    ld r2 r0 (32)
    ld r11 r1 (11* 4)
    ld r10 r1 (13* 4)
    ld r12 r0 (24)
    ld r3 r0 (16)
    nop

    cmp.eq p3 r2 0
    cmp.ne p2 r2 0
    cmp.ne p0 r11 r12
    cmp.ne p1 r10 r3
    st r11 r0 (24)
    st r10 r0 (16)

    ld r11 r1 (12* 4)
    ld r10 r1 (14* 4)
    ld r12 r0 (28)
    ld r3 r0 (20)
    mov r13 p0
    mov r4 p1
    nop
    cmp.ne p4 r11 r12
    cmp.ne p5 r10 r3
    mov r5 p4
    mov r7 p5
    or r13 r13 r5
    or r4 r4 r7
    mov p0 r13
    mov p1 r4
    st r11 r0 (28)
    st r10 r0 (20)

    mov r5 p3
    mov r7 p2
    mov r13 p0
    mov r4 p1
    cmp.ne p2 r13 r4
    mov r6 p2
    and r6 r6 r7
    cmp.eq p2 r6 1
    or r5 r5 r13
    cmp.eq p0 r5 1
    st r5 r0 (12)

    b.p2 GET_NNP_HEX_ERROR
    nop
    nop
    nop
    bl.p0 GET_MODEL_ENTRY_LABEL
    nop
    nop
    nop

    ## ewdma ext_base_addr
    ld r11 r1 (11* 4)
    mov r12.lo 0x08c3
    mov r12.hi 0x4000
    mov r10.lo 0x1003
    mov r10.hi 0x4000
    mov ibus r11 r12
    mov ibus r11 r10
    ld r11 r1 (12* 4)
    mov r12.lo 0x28c3
    mov r10.lo 0x3003
    nop.2
    mov ibus r11 r12
    mov ibus r11 r10

    ld r9 r1 (36* 4)
    ## backup r1 and r15 before entering model main asm
    mov r2.lo (200*16)
    mov r2.hi (0x10)
    st r1 r2 (36* 4)
    st r15 r2 (37* 4)
    ## enable nnp_cyc_cnt_en for test
    lsr r9 r9 4
    and r9 r9 0x3
    cmp.ge p0 r9 0x1
    mov r0 0
    mov.p0 mbox1.s2 r0
    mov r2 1
    mov.p0 mbox1.s2 r2
    ## enter model main asm
    blx lr
    mov r0.lo 0x0
    mov r0.hi 0x10
    st r2 r0 (32)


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
    mov r2.lo (200*16)
    mov r2.hi (0x10)
    ld r1 r2 (36* 4)
    ld r15 r2 (37* 4)

    ## clear queue type diff
    mov r2 0
    mov r0.lo 0x0
    mov r0.hi 0x10
    st r2 r0 (12)

    ## update data_in_addr
    ## update data_in_buf cnt
    ld r2 r1 (2 * 4)
    nop.5
    lsr r3 r2 4
    lsr r4 r2 5
    and r3 r3 0x1
    and r4 r4 0x1
    cmp.eq p2 r3 1
    nop.2
    bl.p2 UPDATE_DATA_IN_ADDR_MODE1
    nop
    nop
    nop

    bl.p2i UPDATE_DATA_IN_ADDR_MODE0
    nop
    nop
    nop



    ## update data_out_addr
    ## update data_out_buf cnt
    cmp.eq p2 r4 1
    nop.2
    bl.p2 UPDATE_DATA_OUT_ADDR_MODE1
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


    ld r2 r1 (1 * 4)
    ld r3 r1 (((15) * 4 * 4) + 1 * 4)
    ld r5 r1 (16* 4)
    ld r6 r1 (((15) * 4 * 4) + 8 * 4)
    ld r7 r1 (17* 4)
    ld r8 r1 (((15) * 4 * 4) + 9 * 4)
    mov r0.lo 0x0
    mov r0.hi 0x10
    ld r9 r0 (0)

    ## gen rd_finish to bufm
    add r6 r6 1
    cmp.ge p0 r6 r5
    mov.p0 r6 0
    mov r10 p0
    st r6 r1 (((15) * 4 * 4) + 8 * 4)

    ## gen task done to bufm
    add r8 r8 1
    cmp.ge p0 r8 r7
    mov.p0 r8 0
    mov r11 p0
    st r8 r1 (((15) * 4 * 4) + 9 * 4)
    eodma.ub.cu
    cu.wo.eodma

    mov r8 mbox0.s13
    cmp.eq p0 r10 1
    cmp.ne.p0 p0 r5 0
    mov r0 1
    lsl r0 r0 r9
    mov.p0 mbox0.s16 r0
    and r8 r8 r0
    mov.p0 mbox0.s27 r8

    cmp.eq p0 r11 1
    cmp.ne.p0 p0 r7 0
    mov.p0 mbox0.s15 r0


    ## is the descriptor finish
    add r3 r3 1
    cmp.ge p0 r3 r2
    mov.p0 r0 1
    st.p0 r0 r1 (((15) * 4 * 4) + 0 * 4)
    st r3 r1 (((15) * 4 * 4) + 1 * 4)
    mov.p0 r3 0
    ## clear the queue id keep
    mov r0.lo 0x0
    mov r0.hi 0x10
    st.p0 r3 r0 (8 )

    ## clear the nnp status mask
    mov.p0 mbox0.s25 r3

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
    or r10 r10 r11
    cmp.eq p0 r10 1
    nop.2
    b.p0 WAIT_ON_MBOX0_TASK_LABEL
    b.p0i RUN_ONE_TASK_LABEL
    nop
    nop
    nop
# 20 "nnp_main.asm" 2
# 1 "get_queue_id.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "get_queue_id.asm" 2

GET_QUEUE_ID_LABEL:

    ## read nnp_task_status reg value
    mov r9.lo 0x0
    mov r9.hi 0x10
    mov r5 mbox0.s23
    mov r3 mbox2.s12
    mov r1 0x1
    nop.2
    ld r8 r9 (0)
    nop.4
    and r5 r5 0x3f
    and r0 r5 r3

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
        mov.p0 r8 0
        add.p0i r8 r8 1
        lsr r6 r0 r8
        and r2 r6 r1
        cmp.eq p0 r2 0x1
        st.p0 r8 r9 (0)
        nop
        b.p0i CHECK_NNP_STATUS_BIT_PRI_LABEL
        nop
        nop
        nop

        return
        nop
        nop
        nop


    GET_QUEUE_ID_ERROR:

        mov r10 0x1230
        mov mbox3.s3 r10
        cu.wo.extevent3
        return
        nop
        nop
        nop
# 21 "nnp_main.asm" 2
# 1 "get_model_entry.asm" 1
GET_MODEL_ENTRY_LABEL:

    ld r2 r1 (13* 4)
    ld r12 r1 (14* 4)
    mov r3 mbox2.s13
    ld r5 r1 (15* 4)

    mov r8 0x4
    mov r9 1
    mov pdma.s3 r8
    mov pdma.s5 r9
    mov pdma.s0 r2
    mov pdma.s1 r3
    mov pdma.s2 r5
    mov pdma.s8 r12
    mov pdma.s7 r9
    lsl r15 r3 2
    cu.wo.pdma
    nop
    return
    nop
    nop
    nop


GET_NNP_HEX_ERROR:
    mov r13 0x1234
    mov mbox3.s3 r13
    cu.wo.extevent3
    return
    nop
    nop
    nop
# 22 "nnp_main.asm" 2
# 1 "irq_task_status.asm" 1
IRQ_TASK_STATUS_LABEL:

    ## get the exe id & sub task cnt
    ld r2 r1 (((15) * 4 * 4) + 1 * 4)
    ld r3 r1 (0 * 4)
    mov r0.lo 0x0
    mov r0.hi 0x10
    ld r0 r0 (0)

    ## write sub task cnt to mail box
    mov mbox2.s22 r2
    mov mbox2.s21 r3

    ## get the int num & int cnt
    ld r2 r1 (18* 4)
    ld r3 r1 (((15) * 4 * 4) + 10 * 4)
    ld r4 r1 (19* 4)
    ld r5 r1 (((15) * 4 * 4) + 11 * 4)
    ld r8 r1 (20* 4)
    ld r13 r1 (((15) * 4 * 4) + 12 * 4)
    mov r6 mbox0.s4

    add r3 r3 1
    cmp.ge p0 r3 r2
    mov.p0 r3 0
    st r3 r1 (((15) * 4 * 4) + 10 * 4)

    cmp.ne.p0 p0 r2 0
    mov.p0 r7 1
    lsl.p0 r7 r7 r0
    or.p0 r6 r7 r6
    mov.p0 mbox0.s4 r6

    add r5 r5 1
    cmp.ge p0 r5 r4
    mov.p0 r5 0
    st r5 r1 (((15) * 4 * 4) + 11 * 4)

    cmp.ne.p0 p0 r4 0
    mov.p0 r7 0x100
    lsl.p0 r7 r7 r0
    or.p0 r6 r7 r6
    mov.p0 mbox0.s4 r6

    add r13 r13 1
    cmp.ge p0 r13 r8
    mov.p0 r13 0
    st r13 r1 (((15) * 4 * 4) + 12 * 4)

    cmp.ne.p0 p0 r8 0
    mov.p0 r7.lo 0x0
    mov.p0 r7.hi 0x1
    return
    lsl.p0 r7 r7 r0
    or.p0 r6 r7 r6
    mov.p0 mbox0.s4 r6

    ##return
    ##nop
    ##nop
    ##nop
# 23 "nnp_main.asm" 2
# 1 "update_task_id_mailbox.asm" 1
UPDATE_DESCRIPTOR_ID_MAILBOX_LABEL:

    ## get the exe id
    mov r0.lo 0x0
    mov r0.hi 0x10

    ## get the task info
    ld r7 r1 (31* 4)
    ld r6 r1 (30* 4)
    ld r5 r1 (29* 4)
    ld r4 r1 (28* 4)
    ld r0 r0 (0)
    ## write the task to mailbox
    mov mbox3.s7 r7
    mov mbox3.s6 r6
    mov mbox3.s5 r5
    mov mbox3.s4 r4

    ## get the task info
    ld r2 r1 (0 * 4)
    ld r3 r1 (((15) * 4 * 4) + 14 * 4)
    ld r4 r1 (((15) * 4 * 4) + 15 * 4)
    nop
    ## write the task to mailbox
    cmp.eq p0 r0 0
    mov.p0 mbox2.s15 r2
    mov.p0 mbox2.s23 r3
    mov.p0 mbox2.s24 r4

    cmp.eq p0 r0 1
    mov.p0 mbox2.s16 r2
    mov.p0 mbox2.s25 r3
    mov.p0 mbox2.s26 r4

    cmp.eq p0 r0 2
    mov.p0 mbox2.s17 r2
    mov.p0 mbox2.s27 r3
    mov.p0 mbox2.s28 r4

    cmp.eq p0 r0 3
    mov.p0 mbox2.s18 r2
    mov.p0 mbox2.s29 r3
    mov.p0 mbox2.s30 r4

    cmp.eq p0 r0 4
    mov.p0 mbox2.s19 r2
    mov.p0 mbox2.s31 r3
    mov.p0 mbox3.s0 r4

    cmp.eq p0 r0 5
    mov.p0 mbox2.s20 r2
    mov.p0 mbox3.s1 r3
    mov.p0 mbox3.s2 r4

    return
    nop
    nop
    nop
# 24 "nnp_main.asm" 2
# 1 "get_descriptor_cm_addr.asm" 1
GET_DESCRIPTOR_CM_ADDR_LABEL:

    ## get the exe id
    mov r0.lo 0x0
    mov r0.hi 0x10
    ld r0 r0 (0)
    nop.4

    mov.p0 r4 0x3f
    mov.p0 r5 0x1
    lsl.p0 r5 r5 r0
    xor.p0 r4 r4 r5
    mov.p0 mbox0.s25 r4

    ## get the cm descriptor base
    cmp.eq p0 r0 0
    mov.p0 r5 (4*16)
    cmp.eq p0 r0 1
    mov.p0 r5 ((4*16) + 21*16)
    cmp.eq p0 r0 2
    mov.p0 r5 (((4*16) + 21*16) + 21*16)
    cmp.eq p0 r0 3
    mov.p0 r5 ((((4*16) + 21*16) + 21*16) + 21*16)
    cmp.eq p0 r0 4
    mov.p0 r5 (((((4*16) + 21*16) + 21*16) + 21*16) + 21*16)
    cmp.eq p0 r0 5
    mov.p0 r5 ((((((4*16) + 21*16) + 21*16) + 21*16) + 21*16) + 21*16)

    mov r1.lo 0x0
    mov r1.hi 0x10
    add r1 r1 r5

    mov r0.lo 0x0
    mov r0.hi 0x10
    st r1 r0 (4 )

    return
    nop
    nop
    nop
# 25 "nnp_main.asm" 2
# 1 "get_descriptor_ext_addr.asm" 1
GET_DESCRIPTOR_EXT_ADDR_LABEL:

    mov r0.lo 0x0
    mov r0.hi 0x10
    ld r0 r0 (0)
    nop.4

    cmp.eq p0 r0 0
    mov.p0 r2 mbox2.s0
    mov.p0 r3 mbox2.s1

    cmp.eq p0 r0 1
    mov.p0 r2 mbox2.s2
    mov.p0 r3 mbox2.s3

    cmp.eq p0 r0 2
    mov.p0 r2 mbox2.s4
    mov.p0 r3 mbox2.s5

    cmp.eq p0 r0 3
    mov.p0 r2 mbox2.s6
    mov.p0 r3 mbox2.s7

    cmp.eq p0 r0 4
    mov.p0 r2 mbox2.s8
    mov.p0 r3 mbox2.s9

    cmp.eq p0 r0 5
    mov.p0 r2 mbox2.s10
    mov.p0 r3 mbox2.s11
    nop
    nop
    return
    st r2 r1 (((15) * 4 * 4) + 14 * 4)
    st r3 r1 (((15) * 4 * 4) + 15 * 4)
    nop
# 26 "nnp_main.asm" 2
# 1 "update_data_addr.asm" 1
UPDATE_DATA_IN_ADDR_MODE0:
    ld r9 r1 (((15) * 4 * 4) + 2 * 4)
    ld r8 r1 (6 * 4)
    ld r12 r1 (5 * 4)
    nop.2

    add r9 r9 1
    cmp.ge p0 r9 r8
    mov.p0 r9 0
    ld.p0 r10 r1 (3 * 4)
    ld.p0i r10 r1 (((15) * 4 * 4) + 4 * 4)
    ld.p0 r11 r1 (4 * 4)
    ld.p0i r11 r1 (((15) * 4 * 4) + 5 * 4)
    nop.2
    st r9 r1 (((15) * 4 * 4) + 2 * 4)
    add.p0i r10 r10 r12
    addc.p0i r11 r11 0
    st r10 r1 (((15) * 4 * 4) + 4 * 4)
    st r11 r1 (((15) * 4 * 4) + 5 * 4)

    return
    nop
    nop
    nop


UPDATE_DATA_IN_ADDR_MODE1:
    ld r9 r1 (((15) * 4 * 4) + 2 * 4)
    ld r8 r1 (6 * 4)
    ld r10 r1 (3 * 4)
    ld r11 r1 (4 * 4)
    ld r12 r1 (5 * 4)

    add r9 r9 1
    cmp.ge p0 r9 r8
    mov.p0 r9 0
    mov.p0i r5 r9

    b.p0 LOAD_DATA_IN_ADDR_LABEL
    nop
    nop
    nop

    DATA_IN_ADDR_INCREMENT_LABEL:
    add r10 r10 r12
    addc r11 r11 0
    sub r5 r5 1
    cmp.gt p0 r5 0
    nop.2
    b.p0 DATA_IN_ADDR_INCREMENT_LABEL
    nop
    nop
    nop

    LOAD_DATA_IN_ADDR_LABEL:
    mov mbox0.s28 r11
    ld.nmi r7 r10 0
    nop
    st r10 r1 (((15) * 4 * 4) + 18 * 4)
    st r11 r1 (((15) * 4 * 4) + 19 * 4)
    st r9 r1 (((15) * 4 * 4) + 2 * 4)
    st r7 r1 (((15) * 4 * 4) + 4 * 4)
    add r10 r10 4
    addc r11 r11 0
    mov mbox0.s28 r11
    ld.nmi r7 r10 0
    nop.4
    st r7 r1 (((15) * 4 * 4) + 5 * 4)
    return
    nop
    nop
    nop


UPDATE_DATA_OUT_ADDR_MODE0:
    ld r3 r1 (((15) * 4 * 4) + 3 * 4)
    ld r2 r1 (10* 4)
    ld r5 r1 (9 * 4)
    nop.2
    add r3 r3 1
    cmp.ge p0 r3 r2

    mov.p0 r3 0
    ld.p0 r10 r1 (7 * 4)
    ld.p0i r10 r1 (((15) * 4 * 4) + 6 * 4)
    ld.p0 r11 r1 (8 * 4)
    ld.p0i r11 r1 (((15) * 4 * 4) + 7 * 4)
    nop.2
    st r3 r1 (((15) * 4 * 4) + 3 * 4)
    add.p0i r10 r10 r5
    addc.p0i r11 r11 0
    st r10 r1 (((15) * 4 * 4) + 6 * 4)
    st r11 r1 (((15) * 4 * 4) + 7 * 4)

    return
    nop
    nop
    nop



UPDATE_DATA_OUT_ADDR_MODE1:
    ld r3 r1 (((15) * 4 * 4) + 3 * 4)
    ld r2 r1 (10* 4)
    ld r5 r1 (9 * 4)
    ld r6 r1 (7 * 4)
    ld r7 r1 (8 * 4)

    add r3 r3 1
    cmp.ge p0 r3 r2
    mov.p0 r3 0
    mov.p0i r8 r3

    b.p0 LOAD_DATA_OUT_ADDR_LABEL
    nop
    nop
    nop

    DATA_OUT_ADDR_INCREMENT_LABEL:
    add r6 r6 r5
    addc r7 r7 0
    sub r8 r8 1
    cmp.gt p0 r8 0
    nop.2
    b.p0 DATA_OUT_ADDR_INCREMENT_LABEL
    nop
    nop
    nop


    LOAD_DATA_OUT_ADDR_LABEL:
    mov mbox0.s28 r7
    ld.nmi r11 r6 0
    nop
    st r6 r1 (((15) * 4 * 4) + 20 * 4)
    st r7 r1 (((15) * 4 * 4) + 21 * 4)
    st r3 r1 (((15) * 4 * 4) + 3 * 4)
    st r11 r1 (((15) * 4 * 4) + 6 * 4)
    add r6 r6 4
    addc r7 r7 0
    mov mbox0.s28 r7
    ld.nmi r11 r6 0
    nop.4
    st r11 r1 (((15) * 4 * 4) + 7 * 4)
    return
    nop
    nop
    nop


UPDATE_BATCH_NUM:
    ld r5 r1 (1 * 4)
    ld r4 r1 (((15) * 4 * 4) + 1 * 4)
    ld r8 r1 (33* 4)
    ld r3 r1 (2 * 4)
    nop
    sub r5 r5 1
    add r4 r4 1
    cmp.eq p0 r4 r5
    mov r4 p0
    lsr r3 r3 8
    and r6 r3 0x1
    and r6 r4 r6
    cmp.eq p0 r6 1
    lsr.p0 r8 r8 16
    st.p0 r8 r1 (((15) * 4 * 4) + 13 * 4)

    return
    nop
    nop
    nop
# 27 "nnp_main.asm" 2
