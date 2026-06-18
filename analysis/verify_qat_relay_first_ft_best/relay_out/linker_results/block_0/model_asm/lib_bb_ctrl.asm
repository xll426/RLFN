LIB_MAIN_LABLE :

#include "nnp3xx_main.h"
#include "lib.h"
    mov r3.lo 0xffff
    mov r3.hi 0x0
    mov PE_CLK_EN r3

    mov  r2  0
    bl LIB_HEX_L2LD_PM_START_PC
    mov  r0.lo  CM_BASE_ADDR_LO
    mov  r0.hi  CM_BASE_ADDR_HI
    st   r2  r0 CM_QUEUE_EXE_WEIGHT_ADDR_CMP_EN
    ld  r2 r1 CM_NNP_CODE_SOC_ADDR
    nop.2
    mov r5.hi LIB_HEX_L2LD_SRC_ADDR_OFFT_HI
    mov r5.lo LIB_HEX_L2LD_SRC_ADDR_OFFT_LO
    mov r0.lo 0
    mov r0.hi 0
    add r2 r2 r5
LIB_HEX_L2LD_LOOP :
    mov r3 LIB_HEX_L2LD_PM_START_LINE
    ucmp.eq p0 r0 0
    mov.p0 r4 LIB_HEX_L2LD_LEN0
    ucmp.eq p0 r0 1
    mov.p0 r4 LIB_HEX_L2LD_LEN1
    ucmp.eq p0 r0 2
    mov.p0 r4 LIB_HEX_L2LD_LEN2
    ucmp.eq p0 r0 3
    mov.p0 r4 LIB_HEX_L2LD_LEN3
    ucmp.eq p0 r0 4
    mov.p0 r4 LIB_HEX_L2LD_LEN4
    ucmp.eq p0 r0 5
    mov.p0 r4 LIB_HEX_L2LD_LEN5
    ucmp.eq p0 r0 6
    mov.p0 r4 LIB_HEX_L2LD_LEN6
    ucmp.eq p0 r0 7
    mov.p0 r4 LIB_HEX_L2LD_LEN7
    ucmp.eq p0 r0 8
    mov.p0 r4 LIB_HEX_L2LD_LEN8
    ucmp.eq p0 r0 9
    mov.p0 r4 LIB_HEX_L2LD_LEN9
    ucmp.eq p0 r0 10
    mov.p0 r4 LIB_HEX_L2LD_LEN10
    ucmp.eq p0 r0 11
    mov.p0 r4 LIB_HEX_L2LD_LEN11
    ucmp.eq p0 r0 12
    mov.p0 r4 LIB_HEX_L2LD_LEN12
    ucmp.eq p0 r0 13
    mov.p0 r4 LIB_HEX_L2LD_LEN13
    ucmp.eq p0 r0 14
    mov.p0 r4 LIB_HEX_L2LD_LEN14
    ucmp.eq p0 r0 15
    mov.p0 r4 LIB_HEX_L2LD_LEN15
    ucmp.eq p0 r0 16
    mov.p0 r4 LIB_HEX_L2LD_LEN16
    ucmp.eq p0 r0 17
    mov.p0 r4 LIB_HEX_L2LD_LEN17
    ucmp.eq p0 r0 18
    mov.p0 r4 LIB_HEX_L2LD_LEN18
    ucmp.eq p0 r0 19
    mov.p0 r4 LIB_HEX_L2LD_LEN19
    ucmp.eq p0 r0 20
    mov.p0 r4 LIB_HEX_L2LD_LEN20
    ucmp.eq p0 r0 21
    mov.p0 r4 LIB_HEX_L2LD_LEN21
    ucmp.eq p0 r0 22
    mov.p0 r4 LIB_HEX_L2LD_LEN22
    ucmp.eq p0 r0 23
    mov.p0 r4 LIB_HEX_L2LD_LEN23
    ucmp.eq p0 r0 24
    mov.p0 r4 LIB_HEX_L2LD_LEN24
    ucmp.eq p0 r0 25
    mov.p0 r4 LIB_HEX_L2LD_LEN25
    ucmp.eq p0 r0 26
    mov.p0 r4 LIB_HEX_L2LD_LEN26
    ucmp.eq p0 r0 27
    mov.p0 r4 LIB_HEX_L2LD_LEN27
    ucmp.eq p0 r0 28
    mov.p0 r4 LIB_HEX_L2LD_LEN28
    ucmp.eq p0 r0 29
    mov.p0 r4 LIB_HEX_L2LD_LEN29
    ucmp.eq p0 r0 30
    mov.p0 r4 LIB_HEX_L2LD_LEN30
    ucmp.eq p0 r0 31
    mov.p0 r4 LIB_HEX_L2LD_LEN31
    mov  r8              0x4
    mov  r9              1
    mov  PDMA_DES_SEL    r8
    mov  PDMA_UB_CU      r9
    mov  PDMA_EXT_ADDR   r2
    mov  PDMA_START_LINE r3
    mov  PDMA_TRAN_LEN   r4
    mov  PDMA_START      r9
    lsl r5 r4 4
    add r0 r0 1
    add r2 r2 r5
    mov r8.lo HEAP_CM_BASE_LOW
    mov r8.hi HEAP_CM_BASE_HIGH
    st  r0 r8 MODEL_HEX_L2LD_CNT_OFFT
    st  r2 r8 MODEL_HEX_L2LD_SRC_ADDR_OFFT
    cu.wo.eodma
    ld  r11 r1 CM_CYC_STAT_EN_OFFSET
    ld  r13 r8 LG_CYC_CNT_ADDR_HI_BACK
    ld  r7  r8 LG_CYC_CNT_ADDR_LO_BACK
    mov r4 mbox1.s1
    mov r0 mbox1.s0
    mov r2 mbox1.s1
    nop.4
    cmp.ne p0 r4 r2
    mov.p0 r0 0
    mov r4 mbox5.s0
    mov r6 mbox5.s1
    lsr  r11 r11 4
    and  r11 r11 0x3
    cmp.ge p0  r11 0x2
    sub  r4 r0 r4
    subc r6 r2 r6
    cu.wo.pdma
    nop
    mov.p0  CU_EXT_ADDR_HI r13 
    st.nmi.p0 r4 r7 0
    bl LIB_HEX_L2LD_PM_START_PC
    nop
    nop
LIB_HEX_L2LD_JUMP :
    nop
    mov r8.lo HEAP_CM_BASE_LOW
    mov r8.hi HEAP_CM_BASE_HIGH
    ld  r0 r8 MODEL_HEX_L2LD_CNT_OFFT
    ld  r2 r8 MODEL_HEX_L2LD_SRC_ADDR_OFFT
    nop.3
    mov r7 LIB_HEX_L2LD_NUM
    cmp.lt p0 r0 r7
    nop.2
    b.p0 LIB_HEX_L2LD_LOOP
    nop
    nop
    nop
    return
    mov r2 -1
    mov mbox5.s3 r2
    nop
