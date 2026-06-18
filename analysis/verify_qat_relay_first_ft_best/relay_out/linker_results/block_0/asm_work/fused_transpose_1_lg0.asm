fused_transpose_1_lg0:
## fused_transpose_1 insts
##data_segment_idx                    0
##eidma_ext_addr_lo                   4
##eodma_ext_addr_lo                   8
##eidma_ext_addr_hi                   12
##eodma_ext_addr_hi                   16
##batch_idx                           20
##subfunction:transpose_w_iint8_oint8_17817730571619504128
##last_eodma_sync:0
##HEAD_CM_BASE
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
##input addr ptr
ld r6 r8 EIDMA_ADDR_INST_HI32_OFFT0
##output addr ptr
ld r7 r8 EODMA_ADDR_INST_HI32_OFFT
##eidma ext low 32bit
ld r0 r8 EIDMA_ADDR_INST_LO32_OFFT
##eodma ext low 32bit
ld r3 r8 EODMA_ADDR_INST_LO32_OFFT
nop
ld r9 r6 0
ld r12 r6 4
ld r11 r7 0
ld r13 r7 4
## HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2

mov r10.lo 0x0
mov r10.hi 0x2000
##eidma_ext_addr_lo: offset addr
or r5 r10 r0
st r5 r8 4
##eodma_ext_addr_lo: offset addr
or r6 r10 r3
st r6 r8 8

mov r10.hi 0x4000
##eidma_ext_addr_lo: base_addr
or r0 r0 r10
##eodma_ext_addr_lo: base_addr
or r3 r3 r10
mov ibus r9 r0
mov ibus r11 r3
mov r10.hi 0x0
mov r10.lo 0x2000
or r0 r0 r10
or r3 r3 r10
mov ibus r12 r0
mov ibus r13 r3
or r5 r5 r10
or r6 r6 r10
mov r4 0
mov ibus r4 r5
mov ibus r4 r6
ld r0 r8 4
ld r3 r8 8

mov r2 0
mov r6 0
st r2 r8 12
st r6 r8 16

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=45 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xb403 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=45 cont_data=0 index=0 type=0; mov r10.lo 0xb400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
transpose_segment_17817730571619504128:
cmp.gt p0 r12 1
and r10 r12 1
cmp.eq p1 r10 0
eidma.wo.cu.p0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=45 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xb403 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xb404 eidma_dm_end_addr_lo=0x16807 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=45 cont_data=0 index=0 type=0; mov r10.lo 0xb400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=45 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x21c08 eodma_dm_end_addr_lo=0x2d007 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x16808 eodma_dm_end_addr_lo=0x21c07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=45 cont_data=0 index=0 type=0; mov r10.lo 0xb400
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu
cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0xb404
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x0
mov.p1i r0.hi 0x0
mov.p1 r1.lo 0x1c08
mov.p1 r1.hi 0x2
mov.p1i r1.lo 0x6808
mov.p1i r1.hi 0x1
mov r4.lo 0xc
mov r4.hi 0x0
mov r5.lo 0xf0
mov r5.hi 0x0
mov r6.lo 0x10
mov r6.hi 0x0
bl transpose_w_iint8_oint8_17817730571619504128
nop
nop
nop

cu.ub.eidma
cu.ub.eodma

##HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2
ld r12 r8 0
ld r3 r8 8
ld r6 r8 16
ld r2 r8 12
ld r0 r8 4

mov r10.lo 0xc
mov r10.hi 0x0
cmp.lt p0 r12 r10
nop.2
b.p0 transpose_segment_17817730571619504128
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=15 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xb404 eidma_dm_end_addr_lo=0x16807 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=15 cont_data=0 index=0 type=0; mov r10.lo 0x3c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=45 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x16808 eodma_dm_end_addr_lo=0x21c07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=45 cont_data=0 index=0 type=0; mov r10.lo 0xb400
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x0
mov r0.hi 0x0
mov r1.lo 0x6808
mov r1.hi 0x1
mov r4.lo 0xc
mov r4.hi 0x0
mov r5.lo 0xf0
mov r5.hi 0x0
mov r6.lo 0x10
mov r6.hi 0x0
bl transpose_w_iint8_oint8_17817730571619504128
nop
nop
nop

cu.ub.eodma

##HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2
ld r3 r8 8
ld r6 r8 16
nop.2

eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=15 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x21c08 eodma_dm_end_addr_lo=0x2d007 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=15 cont_data=0 index=0 type=0; mov r10.lo 0x3c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0xb404
mov r0.hi 0x0
mov r1.lo 0x1c08
mov r1.hi 0x2
mov r4.lo 0x4
mov r4.hi 0x0
mov r5.lo 0xf0
mov r5.hi 0x0
mov r6.lo 0x10
mov r6.hi 0x0
bl transpose_w_iint8_oint8_17817730571619504128_last
nop
nop
nop

cu.ub.eodma

eodma.ub.cu
cu.wo.eodma

return
nop
nop
nop

##h>w##input r0 output r1
##[channel,height,width] in [r4,r5,r6]
transpose_w_iint8_oint8_17817730571619504128:
vseq v16 seq; sub r4 r4 1
vmov v17 0x10; mov r7 8
mul r12 r5 1
vmul vacc2 v16 v17; mul r13 r6 r7
mov r9.lo 0xf00
vmov v18 vacc2.h15l0; mov r9.hi 0x0
lsl r13 r13 0

transpose_w_iint8_oint8_17817730571619504128_channel:
add r2 r0 0
add r3 r1 0
sub r11 r6 1

transpose_w_iint8_oint8_17817730571619504128_width:
mov a0 r2
add r8 r2 r13
mov a2 r3
mov r7.lo 0x0
mov r7.hi 0x0
vld0.int8 v0.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v0.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v1.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v1.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v2.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v2.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v3.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v3.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v4.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v4.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v5.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v5.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v6.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v6.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v7.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v7.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v8.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v8.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v9.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v9.i2 a1 0 0 v18.i2.3; add r8 r8 r13

transpose_w_iint8_oint8_17817730571619504128_height_loop:
vld0.int8 v0.i0 a0 0 0 v18.i0.3; vld1.int8 v0.i2 a0 0 0 v18.i2.3; mov a1 r8
cmp.gt p0 r7 0
vstip.int8 v0 a2 8 7; add r8 r8 r13
vld0.int8 v1.i0 a1 0 0 v18.i0.3; vld1.int8 v1.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v1 a2 8 7; add r8 r8 r13
vld0.int8 v2.i0 a0 0 0 v18.i0.3; vld1.int8 v2.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v2 a2 8 7; add r8 r8 r13
vld0.int8 v3.i0 a1 0 0 v18.i0.3; vld1.int8 v3.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v3 a2 8 7; add r8 r8 r13
vld0.int8 v4.i0 a0 0 0 v18.i0.3; vld1.int8 v4.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v4 a2 8 7; add r8 r8 r13
vld0.int8 v5.i0 a1 0 0 v18.i0.3; vld1.int8 v5.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v5 a2 8 7; add r8 r8 r13
vld0.int8 v6.i0 a0 0 0 v18.i0.3; vld1.int8 v6.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v6 a2 8 7; add r8 r8 r13
vld0.int8 v7.i0 a1 0 0 v18.i0.3; vld1.int8 v7.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v7 a2 8 7; add r8 r8 r13
vld0.int8 v8.i0 a0 0 0 v18.i0.3; vld1.int8 v8.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v8 a2 8 7; add r8 r8 r13
b.p0 transpose_w_iint8_oint8_17817730571619504128_height_loop
vld0.int8 v9.i0 a1 0 0 v18.i0.3; vld1.int8 v9.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v9 a2 8 7; add r8 r8 r13
sub.p0 r7 r7 1
###################################

vld0.int8 v0.i0 a0 0 0 v18.i0.3; vld1.int8 v0.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v0 a2 8 7; add r8 r8 r13
vld0.int8 v1.i0 a1 0 0 v18.i0.3; vld1.int8 v1.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v1 a2 8 7; add r8 r8 r13
vld0.int8 v2.i0 a0 0 0 v18.i0.3; vld1.int8 v2.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v2 a2 8 7; add r8 r8 r13
vld0.int8 v3.i0 a1 0 0 v18.i0.3; vld1.int8 v3.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v3 a2 8 7; add r8 r8 r13
vld0.int8 v4.i0 a0 0 0 v18.i0.3; vld1.int8 v4.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v4 a2 8 7; add r8 r8 r13
vld0.int8 v5.i0 a1 0 0 v18.i0.3; vld1.int8 v5.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v5 a2 8 7; add r8 r8 r13
vld0.int8 v6.i0 a0 0 0 v18.i0.3; vld1.int8 v6.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v6 a2 8 7; add r8 r8 r13
vld0.int8 v7.i0 a1 0 0 v18.i0.3; vld1.int8 v7.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v7 a2 8 7; add r8 r8 r13
vld0.int8 v8.i0 a0 0 0 v18.i0.3; vld1.int8 v8.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v8 a2 8 7; add r8 r8 r13
vld0.int8 v9.i0 a1 0 0 v18.i0.3; vld1.int8 v9.i2 a1 0 0 v18.i2.3
vstip.int8 v9 a2 8 7
cmp.gt p0 r11 0
nop.2

##last vv num
vstip.int8 v0 a2 8 7
vstip.int8 v1 a2 8 7
vstip.int8 v2 a2 8 7
vstip.int8 v3 a2 8 7
vstip.int8 v4 a2 8 7
vstip.int8 v5 a2 8 7
vstip.int8 v6 a2 8 7; b.p0 transpose_w_iint8_oint8_17817730571619504128_width
vstip.int8 v7 a2 8 7; sub.p0 r11 r11 1
vstip.int8 v8 a2 8 7; add.p0 r2 r2 1
vstip.int8 v9 a2 8 7; add.p0 r3 r3 r12

cmp.gt p0 r4 0
mul r10 r9 1
mul r11 r9 1
b.p0 transpose_w_iint8_oint8_17817730571619504128_channel
sub.p0 r4 r4 1
add.p0 r0 r0 r10
add.p0 r1 r1 r11

return
nop
nop
nop

##h>w##input r0 output r1
##[channel,height,width] in [r4,r5,r6]
transpose_w_iint8_oint8_17817730571619504128_last:
vseq v16 seq; sub r4 r4 1
vmov v17 0x10; mov r7 8
mul r12 r5 1
vmul vacc2 v16 v17; mul r13 r6 r7
mov r9.lo 0xf00
vmov v18 vacc2.h15l0; mov r9.hi 0x0
lsl r13 r13 0

transpose_w_iint8_oint8_17817730571619504128_last_channel:
add r2 r0 0
add r3 r1 0
sub r11 r6 1

transpose_w_iint8_oint8_17817730571619504128_last_width:
mov a0 r2
add r8 r2 r13
mov a2 r3
mov r7.lo 0x0
mov r7.hi 0x0
vld0.int8 v0.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v0.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v1.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v1.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v2.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v2.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v3.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v3.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v4.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v4.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v5.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v5.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v6.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v6.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v7.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v7.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v8.i0 a0 0 0 v18.i0.3; mov a1 r8
vld0.int8 v8.i2 a0 0 0 v18.i2.3; add r8 r8 r13
vld0.int8 v9.i0 a1 0 0 v18.i0.3; mov a0 r8
vld0.int8 v9.i2 a1 0 0 v18.i2.3; add r8 r8 r13

transpose_w_iint8_oint8_17817730571619504128_last_height_loop:
vld0.int8 v0.i0 a0 0 0 v18.i0.3; vld1.int8 v0.i2 a0 0 0 v18.i2.3; mov a1 r8
cmp.gt p0 r7 0
vstip.int8 v0 a2 8 7; add r8 r8 r13
vld0.int8 v1.i0 a1 0 0 v18.i0.3; vld1.int8 v1.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v1 a2 8 7; add r8 r8 r13
vld0.int8 v2.i0 a0 0 0 v18.i0.3; vld1.int8 v2.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v2 a2 8 7; add r8 r8 r13
vld0.int8 v3.i0 a1 0 0 v18.i0.3; vld1.int8 v3.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v3 a2 8 7; add r8 r8 r13
vld0.int8 v4.i0 a0 0 0 v18.i0.3; vld1.int8 v4.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v4 a2 8 7; add r8 r8 r13
vld0.int8 v5.i0 a1 0 0 v18.i0.3; vld1.int8 v5.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v5 a2 8 7; add r8 r8 r13
vld0.int8 v6.i0 a0 0 0 v18.i0.3; vld1.int8 v6.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v6 a2 8 7; add r8 r8 r13
vld0.int8 v7.i0 a1 0 0 v18.i0.3; vld1.int8 v7.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v7 a2 8 7; add r8 r8 r13
vld0.int8 v8.i0 a0 0 0 v18.i0.3; vld1.int8 v8.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v8 a2 8 7; add r8 r8 r13
b.p0 transpose_w_iint8_oint8_17817730571619504128_last_height_loop
vld0.int8 v9.i0 a1 0 0 v18.i0.3; vld1.int8 v9.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v9 a2 8 7; add r8 r8 r13
sub.p0 r7 r7 1
###################################

vld0.int8 v0.i0 a0 0 0 v18.i0.3; vld1.int8 v0.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v0 a2 8 7; add r8 r8 r13
vld0.int8 v1.i0 a1 0 0 v18.i0.3; vld1.int8 v1.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v1 a2 8 7; add r8 r8 r13
vld0.int8 v2.i0 a0 0 0 v18.i0.3; vld1.int8 v2.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v2 a2 8 7; add r8 r8 r13
vld0.int8 v3.i0 a1 0 0 v18.i0.3; vld1.int8 v3.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v3 a2 8 7; add r8 r8 r13
vld0.int8 v4.i0 a0 0 0 v18.i0.3; vld1.int8 v4.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v4 a2 8 7; add r8 r8 r13
vld0.int8 v5.i0 a1 0 0 v18.i0.3; vld1.int8 v5.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v5 a2 8 7; add r8 r8 r13
vld0.int8 v6.i0 a0 0 0 v18.i0.3; vld1.int8 v6.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v6 a2 8 7; add r8 r8 r13
vld0.int8 v7.i0 a1 0 0 v18.i0.3; vld1.int8 v7.i2 a1 0 0 v18.i2.3; mov a0 r8
vstip.int8 v7 a2 8 7; add r8 r8 r13
vld0.int8 v8.i0 a0 0 0 v18.i0.3; vld1.int8 v8.i2 a0 0 0 v18.i2.3; mov a1 r8
vstip.int8 v8 a2 8 7; add r8 r8 r13
vld0.int8 v9.i0 a1 0 0 v18.i0.3; vld1.int8 v9.i2 a1 0 0 v18.i2.3
vstip.int8 v9 a2 8 7
cmp.gt p0 r11 0
nop.2

##last vv num
vstip.int8 v0 a2 8 7
vstip.int8 v1 a2 8 7
vstip.int8 v2 a2 8 7
vstip.int8 v3 a2 8 7
vstip.int8 v4 a2 8 7
vstip.int8 v5 a2 8 7
vstip.int8 v6 a2 8 7; b.p0 transpose_w_iint8_oint8_17817730571619504128_last_width
vstip.int8 v7 a2 8 7; sub.p0 r11 r11 1
vstip.int8 v8 a2 8 7; add.p0 r2 r2 1
vstip.int8 v9 a2 8 7; add.p0 r3 r3 r12

cmp.gt p0 r4 0
mul r10 r9 1
mul r11 r9 1
b.p0 transpose_w_iint8_oint8_17817730571619504128_last_channel
sub.p0 r4 r4 1
add.p0 r0 r0 r10
add.p0 r1 r1 r11

return
nop
nop
nop

