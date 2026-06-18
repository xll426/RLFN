#include "nnp3xx_main.h"
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x4f
mov mbox5.s3 r2
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1  r8 R1_BACK
mov r13.lo 0x4f
mov r13.hi 0x0
mov mbox5.s2 r13
mov r13 NNP_SINT_STATUS
ld  r9  r1 CM_LG_CU_WO_EVENT_EN_OFFSET
nop.2
mov r0.lo 0x0
mov r0.hi 0x8000
and r9 r9 0x1 
cmp.ne p0 r9 0 
or  r0  r13 r0
mov.p0 NNP_SINT_STATUS r0
cu.wo.extevent1.p0
mov r9.lo TENSOR_ADDR_CM_BASE_LOW
mov r9.hi TENSOR_ADDR_CM_BASE_HIGH
mov r7.lo 0x0
mov r7.hi 0x0
add  r9  r9  r7 
ld  r4  r1 CM_DATA_MID_ADDR_OFFSET
ld  r5  r1 CM_DATA_MID_ADDR_HI_OFFSET
nop 
mov r7.lo 0x6000
mov r7.hi 0x54
add  r4  r7 r4 
addc r5  r5 0 
mov r7.lo 0x0
mov r7.hi 0x0
add  r11  r9  r7 
st r4 r11 0
st r5 r11 4
ld  r4  r1 CM_DATA_MID_ADDR_OFFSET
ld  r5  r1 CM_DATA_MID_ADDR_HI_OFFSET
nop 
mov r7.lo 0x2000
mov r7.hi 0x1c
add  r4  r7 r4 
addc r5  r5 0 
mov r7.lo 0x8
mov r7.hi 0x0
add  r11  r9  r7 
st r4 r11 0
st r5 r11 4
mov r6.lo TENSOR_ADDR_CM_BASE_LOW
mov r6.hi TENSOR_ADDR_CM_BASE_HIGH
mov r7.lo 0x10
mov r7.hi 0x0
add  r6  r6  r7 
ld  r4  r1 CM_DATA_MID_ADDR_OFFSET
ld  r5  r1 CM_DATA_MID_ADDR_HI_OFFSET
nop 
mov r7.lo 0xa000
mov r7.hi 0x8c
add  r4  r7 r4 
addc r5  r5 0 
mov r7.lo 0x0
mov r7.hi 0x0
add  r11  r6  r7 
st r4 r11 0
st r5 r11 4
ld  r3  r1 CM_DATA_MID_ADDR0_OFFSET 
ld  r15 r1 CM_DATA_MID_ADDR0_HI_OFFSET 
ld  r0  r1 CM_BATCH_NUM_OFFSET 
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
add  r3  r3  4
addc r15 r15 0
st  r9  r8 EIDMA_ADDR_INST_HI32_OFFT0
st  r6  r8 EODMA_ADDR_INST_HI32_OFFT
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5_lg0_batch_loop_start:
bl fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5_lg0
st  r3  r8 MID_PTR_NXT_OFFT
st  r15 r8 MID_PTR_NXT_HI_OFFT
st  r0  r8 BATCH_CNT_OFFT
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1  r8 R1_BACK
ld  r0  r8 BATCH_CNT_OFFT
ld  r9  r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r6  r8 EODMA_ADDR_INST_HI32_OFFT
nop.2
cmp.gt p0 r0 0
sub.p0 r0 r0 1
cmp.gt p1 r0 0
nop.2
b.p1i fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5_lg0_batch_loop_end
nop
nop
nop
ld  r3  r8  MID_PTR_NXT_OFFT
ld  r15 r8  MID_PTR_NXT_HI_OFFT
nop.4
mov  CU_EXT_ADDR_HI r15 
ld.nmi  r10 r3  0
mov r12 0
mov r7.lo 0x0
mov r7.hi 0x0
add  r11  r9  r7 
ld r4 r11 0
ld r5 r11 4
nop.3
add  r4  r4  r10
addc r5  r5  r12
st r4 r11 0
st r5 r11 4
ld  r3  r8  MID_PTR_NXT_OFFT
ld  r15 r8  MID_PTR_NXT_HI_OFFT
nop.4
mov  CU_EXT_ADDR_HI r15 
ld.nmi  r10 r3  0
mov r12 0
mov r7.lo 0x8
mov r7.hi 0x0
add  r11  r9  r7 
ld r4 r11 0
ld r5 r11 4
nop.3
add  r4  r4  r10
addc r5  r5  r12
st r4 r11 0
st r5 r11 4
ld  r3  r8  MID_PTR_NXT_OFFT
ld  r15 r8  MID_PTR_NXT_HI_OFFT
nop.4
mov  CU_EXT_ADDR_HI r15 
ld.nmi  r10 r3  0
mov r12 0
mov r7.lo 0x0
mov r7.hi 0x0
add  r11  r6  r7 
ld r4 r11 0
ld r5 r11 4
nop.3
add  r4  r4  r10
addc r5  r5  r12
st r4 r11 0
st r5 r11 4
b.p1 fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5_lg0_batch_loop_start
add  r3  r3  4
addc r15 r15 0
nop
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5_lg0_batch_loop_end:
ld  r11 r1 CM_CYC_STAT_EN_OFFSET
ld  r9  r1 CM_LG_CYC_CNT_ADDR_LO_OFFSET
ld  r13 r1 CM_LG_CYC_CNT_ADDR_HI_OFFSET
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
mov r7.lo 0x0
mov r7.hi 0x0
add  r9  r9 r7 
addc r13 r13 0 
mov.p0  CU_EXT_ADDR_HI r13 
st.nmi.p0 r0 r9 0
add.p0  r7  r9  4 
addc.p0 r11 r13 0 
mov.p0  CU_EXT_ADDR_HI r11 
st.nmi.p0 r2 r7 0
mov r7.lo 0x144
mov r7.hi 0x0
add  r7  r9 r7 
addc r13 r13 0 
sub  r4 r0 r4
subc r6 r2 r6
mov.p0  CU_EXT_ADDR_HI r13 
st.nmi.p0 r4 r7 0
st.p0 r13 r8 LG_CYC_CNT_ADDR_HI_BACK
st.p0 r7  r8 LG_CYC_CNT_ADDR_LO_BACK
return
nop
nop
nop

#include "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_5_lg0.asm"
