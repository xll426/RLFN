#include "nnp3xx_main.h"
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x0
mov mbox5.s3 r2
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1  r8 R1_BACK
mov r13.lo 0x0
mov r13.hi 0x0
mov mbox5.s2 r13
mov r13 NNP_SINT_STATUS
ld  r9  r1 CM_LG_CU_WO_EVENT_EN_OFFSET
nop.2
mov r0.lo 0x0
mov r0.hi 0x4000
and r9 r9 0x1 
cmp.ne p0 r9 0 
or  r0  r13 r0
mov.p0 NNP_SINT_STATUS r0
cu.wo.extevent0.p0
mov r9.lo TENSOR_ADDR_CM_BASE_LOW
mov r9.hi TENSOR_ADDR_CM_BASE_HIGH
mov r7.lo 0x0
mov r7.hi 0x0
add  r9  r9  r7 
ld  r4  r1 CM_DATA_IN_ADDR_OFFSET
ld  r5  r1 CM_DATA_IN_ADDR_HI_OFFSET
ld  r3  r1 CM_ADDR_MODE_OFFSET
mov r7  0
st  r7  r8 EIDMA_SRC_DATA_IN_ADDR_PTR_INCR_OFFT
mov r7.lo 0x0
mov r7.hi 0x0
add  r4  r4 r7 
addc r5  r5 0 
mov r7.lo 0x0
mov r7.hi 0x0
add  r11  r9  r7 
st r4 r11 0
st r5 r11 4
lsr r3 r3 6 
and r3 r3 0x1 
cmp.eq p0 r3 1 
ld.p0  r4  r1 CM_DATA_IN_ADDR_PTR_OFFSET
ld.p0  r5  r1 CM_DATA_IN_ADDR_PTR_HI_OFFSET
mov.p0 r7.lo 0x0
mov.p0 r7.hi 0x0
st.p0  r7  r8 EIDMA_SRC_DATA_IN_ADDR_PTR_INCR_OFFT
add.p0  r7  r4 r7 
addc.p0 r5  r5 0 
mov.p0  CU_EXT_ADDR_HI r5 
ld.nmi.p0 r4 r7 0 
add.p0  r7  r7 4 
addc.p0 r5  r5 0 
mov.p0  CU_EXT_ADDR_HI r5 
ld.nmi.p0 r5 r7 0 
mov.p0 r7.lo 0x0
mov.p0 r7.hi 0x0
add.p0  r11  r9  r7 
st.p0 r4 r11 0
st.p0 r5 r11 4
mov r6.lo TENSOR_ADDR_CM_BASE_LOW
mov r6.hi TENSOR_ADDR_CM_BASE_HIGH
mov r7.lo 0x8
mov r7.hi 0x0
add  r6  r6  r7 
ld  r4  r1 CM_DATA_MID_ADDR_OFFSET
ld  r5  r1 CM_DATA_MID_ADDR_HI_OFFSET
nop 
mov r7.lo 0x0
mov r7.hi 0x0
add  r4  r7 r4 
addc r5  r5 0 
mov r7.lo 0x0
mov r7.hi 0x0
add  r11  r6  r7 
st r4 r11 0
st r5 r11 4
ld r10 r1 CM_EIDMA_BUS_CTRL_OFFSET
mov r11.lo EIDMA_EXT_ADDR_INST_HEAD
mov r11.hi 0x0000
nop.2 
lsr r10 r10 16 
and r0  r10 0x3 
lsr r10 r10 4 
and r7  r10 0x7f 
lsr r10 r10 8 
and r3  r10 0x1 
lsl r0  r0  25 
lsl r7  r7  18 
lsl r3  r3  27 
or  r11 r11 r0
or  r11 r11 r7
or  r11 r11 r3
ld r10 r1 CM_EODMA_BUS_CTRL_OFFSET
mov r12.lo  EODMA_EXT_ADDR_INST_HEAD
mov r12.hi 0x0000
nop.2 
lsr r10 r10 16 
and r0  r10 0x3 
lsr r10 r10 12 
and r3  r10 0x1 
lsl r0  r0  25 
lsl r3  r3  27 
or  r12 r12 r0
or  r12 r12 r3
ld r10 r1 CM_EWDMA_BUS_CTRL_OFFSET
mov r2.lo  EWDMA_EXT_ADDR_INST_HEAD 
mov r2.hi  0x2000 
nop.2 
lsr r10 r10 16 
and r0  r10 0x3 
lsr r10 r10 4 
and r7  r10 0x7f 
lsr r10 r10 8 
and r3  r10 0x1 
lsl r0  r0  25 
lsl r7  r7  18 
lsl r3  r3  27 
or  r2  r2  r0
or  r2  r2  r7
or  r2  r2  r3
ld r10 r1 CM_EBDMA_BUS_CTRL_OFFSET
mov r5.lo EBDMA_EXT_ADDR_INST_HEAD
mov r5.hi 0x2000
nop.2 
lsr r10 r10 16 
and r0  r10 0x3 
lsr r10 r10 4 
and r7  r10 0x7f 
lsr r10 r10 8 
and r3  r10 0x1 
lsl r0  r0  25 
lsl r7  r7  18 
lsl r3  r3  27 
or  r5  r5  r0
or  r5  r5  r7
or  r5  r5  r3
ld  r3  r1 CM_DATA_MID_ADDR0_OFFSET 
ld  r15 r1 CM_DATA_MID_ADDR0_HI_OFFSET 
ld  r0  r1 CM_BATCH_NUM_OFFSET 
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
st  r11 r8 EIDMA_ADDR_INST_LO32_OFFT
st  r12 r8 EODMA_ADDR_INST_LO32_OFFT
st  r2  r8 EWDMA_ADDR_INST_LO32_OFFT
st  r5  r8 EBDMA_ADDR_INST_LO32_OFFT
add  r3  r3  4
addc r15 r15 0
st  r9  r8 EIDMA_ADDR_INST_HI32_OFFT0
st  r6  r8 EODMA_ADDR_INST_HI32_OFFT
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_end
nop
nop
nop
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_in_addr_incr
mov r7.lo 0x0
mov r7.hi 0x0
st  r7  r8 DATA_IN_ADDR_PTR_INCR_OFFT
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_start
add  r3  r3  4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_end:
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
mov r7.lo 0x8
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

fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_in_addr_incr:
ld  r0  r8  BATCH_CNT_OFFT
ld  r2  r1  CM_BATCH_NUM_OFFSET
ld  r11 r1  CM_DATA_IN_BUF_CNT_OFFSET
ld  r12 r1  CM_DATA_IN_BUF_NUM_OFFSET
ld  r7  r1  CM_DATA_IN_ADDR0_OFFSET
ld  r4  r1  CM_DATA_IN_ADDR0_HI_OFFSET
ld  r10 r1  CM_DATA_IN_ADDR_INCREMENT
sub r2  r2 r0
mov r5  r2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_buf_id_loop1:
cmp.gt p0 r5 0
sub.p0 r5  r5  1
add.p0 r11 r11 r12
b.p0 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_buf_id_loop1
nop
nop
nop
add r12 r11 r12
mov r5  r7
mov r0  r4
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_loop1:
cmp.gt p0 r11 0
sub.p0 r11 r11 1
add.p0  r7  r7  r10
addc.p0 r4  r4  0
b.p0 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_loop1
nop
nop
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_nxt_loop1:
cmp.gt p0 r12 0
sub.p0 r12 r12 1
add.p0  r5  r5  r10
addc.p0 r0  r0  0
b.p0 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_nxt_loop1
nop
nop
nop
ld  r10  r1  CM_ADDR_MODE_OFFSET
nop.4
lsr r10 r10 4
and r10 r10 0x1
cmp.eq p0 r10 1
ld.p0  r11  r8 DATA_IN_ADDR_PTR_INCR_OFFT
sub.p0i  r10 r5  r7
subc.p0i r12 r0  r4
nop.2
add.p0  r7 r7 r11
addc.p0 r4 r4 0
add.p0  r5 r5 r11
addc.p0 r0 r0 0
mov.p0  CU_EXT_ADDR_HI r4 
ld.nmi.p0  r11  r7  0
mov.p0  CU_EXT_ADDR_HI r0 
ld.nmi.p0  r12  r5  0
add.p0  r7 r7 4
addc.p0 r4 r4 0
add.p0  r5 r5 4
addc.p0 r0 r0 0
sub.p0  r10 r12 r11
mov.p0  CU_EXT_ADDR_HI r4 
ld.nmi.p0  r11  r7  0
mov.p0  CU_EXT_ADDR_HI r0 
ld.nmi.p0  r12  r5  0
nop.4
subc.p0 r12 r12 r11
return
nop
nop
nop

#include "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0.asm"
