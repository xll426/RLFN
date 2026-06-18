fused_lut4_lg0:
## fused_lut4 insts
##data_segment_idx                    0
##eidma_ext_addr_lo                   4
##eodma_ext_addr_lo                   8
##eidma_ext_addr_hi                   12
##eodma_ext_addr_hi                   16
##subfunction:luti8_f16_17817730575518296064_4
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
ld r1 r6 8
ld r2 r6 12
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
mov r4 0
mov ibus r4 r5

mov r10.hi 0x4000
##eidma_ext_addr_lo: base_addr
or r0 r0 r10
##eodma_ext_addr_lo: base_addr
or r3 r3 r10
mov ibus r1 r0
add r7 r0 0
mov ibus r11 r3
mov r10.hi 0x0
mov r10.lo 0x2000
or r0 r0 r10
or r3 r3 r10
mov ibus r2 r0
mov ibus r13 r3
or r5 r5 r10
or r6 r6 r10
mov ibus r4 r5
mov ibus r4 r6

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=512
eidma_ext_dist ext_dist=512 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x1ff eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=512 loop_num=1 cont_data=0 index=0 type=0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

mov ibus r9 r7
mov ibus r12 r0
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
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x200 eidma_dm_end_addr_lo=0x7e03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
luti8_segment_17817730575518296064_4:
cmp.gt p0 r12 1
nop.2
eidma.wo.cu.p0

and r10 r12 1
cmp.eq p1 r10 0
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x200 eidma_dm_end_addr_lo=0x7e03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x7e04 eidma_dm_end_addr_lo=0xfa07 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=2048
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=2048 loop_num=31 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xfa08 eodma_dm_end_addr_lo=0x1f207 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1f208 eodma_dm_end_addr_lo=0x2ea07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=2048 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0xf800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu
cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0x7e04
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x200
mov.p1i r0.hi 0x0
mov.p1 r2.lo 0xf208
mov.p1 r2.hi 0x1
mov.p1i r2.lo 0xfa08
mov.p1i r2.hi 0x0
mov r1 0
bl luti8_f16_17817730575518296064_4
nop
nop
nop

cu.ub.eidma
cu.ub.eodma

##HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2
ld r3 r8 8
ld r6 r8 16
ld r12 r8 0
ld r0 r8 4
ld r2 r8 12
mov r10.lo 0x39
mov r10.hi 0x0
cmp.lt p0 r12 r10
nop.2
b.p0 luti8_segment_17817730575518296064_4
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=2 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x200 eidma_dm_end_addr_lo=0x7e03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=2 cont_data=0 index=0 type=0; mov r10.lo 0x800
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=2048
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=2048 loop_num=31 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1f208 eodma_dm_end_addr_lo=0x2ea07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=2048 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0xf800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x7e04
mov r0.hi 0x0
mov r2.lo 0xf208
mov r2.hi 0x1
mov r1 0
bl luti8_f16_17817730575518296064_4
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

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=2048
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=2048 loop_num=2 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xfa08 eodma_dm_end_addr_lo=0x1f207 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=2048 loop_num=2 cont_data=0 index=0 type=0; mov r10.lo 0x1000
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x200
mov r0.hi 0x0
mov r2.lo 0xfa08
mov r2.hi 0x0
mov r1 0
bl luti8_f16_last_17817730575518296064_4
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

##input addr in r0, weight addr in r1, output addr in r2###
luti8_f16_17817730575518296064_4:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 394
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_17817730575518296064_seg_4:
vlsl v10 v0 1
vlsl v11 v1 1
vlsl v12 v2 1
vlsl v13 v3 1
vlsl v14 v4 1
vlsl v15 v5 1
vlsl v16 v6 1
vlsl v17 v7 1
vlsl v18 v8 1
vlsl v19 v9 1
vld0.f16 v20.i0 a10 0 1 v10.i0.3; vld1.f16 v20.i2 a10 0 1 v10.i2.3; cmp.gt p0 r6 0
vld0.f16 v21.i0 a10 0 1 v11.i0.3; vld1.f16 v21.i2 a10 0 1 v11.i2.3
vld0.f16 v22.i0 a10 0 1 v12.i0.3; vld1.f16 v22.i2 a10 0 1 v12.i2.3; sub r6 r6 1
vld0.f16 v23.i0 a10 0 1 v13.i0.3; vld1.f16 v23.i2 a10 0 1 v13.i2.3
vld0.f16 v24.i0 a10 0 1 v14.i0.3; vld1.f16 v24.i2 a10 0 1 v14.i2.3
vld0.f16 v25.i0 a10 0 1 v15.i0.3; vld1.f16 v25.i2 a10 0 1 v15.i2.3
vld0.f16 v26.i0 a10 0 1 v16.i0.3; vld1.f16 v26.i2 a10 0 1 v16.i2.3
vld0.f16 v27.i0 a10 0 1 v17.i0.3; vld1.f16 v27.i2 a10 0 1 v17.i2.3
vld0.f16 v28.i0 a10 0 1 v18.i0.3; vld1.f16 v28.i2 a10 0 1 v18.i2.3
vld0.f16 v29.i0 a10 0 1 v19.i0.3; vld1.f16 v29.i2 a10 0 1 v19.i2.3
vldip0.uint8 v0 a0 8 7; vstip.f16 v20 a1 16 15
vldip0.uint8 v1 a0 8 7; vstip.f16 v21 a1 16 15
vldip0.uint8 v2 a0 8 7; vstip.f16 v22 a1 16 15
vldip0.uint8 v3 a0 8 7; vstip.f16 v23 a1 16 15
vldip0.uint8 v4 a0 8 7; vstip.f16 v24 a1 16 15
vldip0.uint8 v5 a0 8 7; vstip.f16 v25 a1 16 15
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_17817730575518296064_seg_4
vldip0.uint8 v7 a0 8 7; vstip.f16 v27 a1 16 15
vldip0.uint8 v8 a0 8 7; vstip.f16 v28 a1 16 15
vldip0.uint8 v9 a0 8 7; vstip.f16 v29 a1 16 15

vlsl v10 v0 1
vlsl v11 v1 1
vlsl v12 v2 1
vlsl v13 v3 1
vlsl v14 v4 1
vlsl v15 v5 1
vlsl v16 v6 1
vlsl v17 v7 1
vlsl v18 v8 1
vlsl v19 v9 1
vld0.f16 v20.i0 a10 0 1 v10.i0.3; vld1.f16 v20.i2 a10 0 1 v10.i2.3
vld0.f16 v21.i0 a10 0 1 v11.i0.3; vld1.f16 v21.i2 a10 0 1 v11.i2.3
vld0.f16 v22.i0 a10 0 1 v12.i0.3; vld1.f16 v22.i2 a10 0 1 v12.i2.3
vld0.f16 v23.i0 a10 0 1 v13.i0.3; vld1.f16 v23.i2 a10 0 1 v13.i2.3
vld0.f16 v24.i0 a10 0 1 v14.i0.3; vld1.f16 v24.i2 a10 0 1 v14.i2.3
vld0.f16 v25.i0 a10 0 1 v15.i0.3; vld1.f16 v25.i2 a10 0 1 v15.i2.3
vld0.f16 v26.i0 a10 0 1 v16.i0.3; vld1.f16 v26.i2 a10 0 1 v16.i2.3
vld0.f16 v27.i0 a10 0 1 v17.i0.3; vld1.f16 v27.i2 a10 0 1 v17.i2.3
vld0.f16 v28.i0 a10 0 1 v18.i0.3; vld1.f16 v28.i2 a10 0 1 v18.i2.3
vld0.f16 v29.i0 a10 0 1 v19.i0.3; vld1.f16 v29.i2 a10 0 1 v19.i2.3
vldip0.uint8 v0 a0 8 7; vstip.f16 v20 a1 16 15
vldip0.uint8 v1 a0 8 7; vstip.f16 v21 a1 16 15
vldip0.uint8 v2 a0 8 7; vstip.f16 v22 a1 16 15
vldip0.uint8 v3 a0 8 7; vstip.f16 v23 a1 16 15
vldip0.uint8 v4 a0 8 7; vstip.f16 v24 a1 16 15
vldip0.uint8 v5 a0 8 7; vstip.f16 v25 a1 16 15
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15
vldip0.uint8 v7 a0 8 7; vstip.f16 v27 a1 16 15
vstip.f16 v28 a1 16 15
vstip.f16 v29 a1 16 15

vlsl v10 v0 1
vlsl v11 v1 1
vlsl v12 v2 1
vlsl v13 v3 1
vlsl v14 v4 1
vlsl v15 v5 1
vlsl v16 v6 1
vlsl v17 v7 1
vld0.f16 v20.i0 a10 0 1 v10.i0.3; vld1.f16 v20.i2 a10 0 1 v10.i2.3
vld0.f16 v21.i0 a10 0 1 v11.i0.3; vld1.f16 v21.i2 a10 0 1 v11.i2.3
vld0.f16 v22.i0 a10 0 1 v12.i0.3; vld1.f16 v22.i2 a10 0 1 v12.i2.3
vld0.f16 v23.i0 a10 0 1 v13.i0.3; vld1.f16 v23.i2 a10 0 1 v13.i2.3
vld0.f16 v24.i0 a10 0 1 v14.i0.3; vld1.f16 v24.i2 a10 0 1 v14.i2.3
vld0.f16 v25.i0 a10 0 1 v15.i0.3; vld1.f16 v25.i2 a10 0 1 v15.i2.3
vld0.f16 v26.i0 a10 0 1 v16.i0.3; vld1.f16 v26.i2 a10 0 1 v16.i2.3
vld0.f16 v27.i0 a10 0 1 v17.i0.3; vld1.f16 v27.i2 a10 0 1 v17.i2.3
nop.1
vstip.f16 v20 a1 16 15
vstip.f16 v21 a1 16 15
vstip.f16 v22 a1 16 15
vstip.f16 v23 a1 16 15
vstip.f16 v24 a1 16 15
vstip.f16 v25 a1 16 15
vstip.f16 v26 a1 16 15
vstip.f16 v27 a1 16 15

return
nop
nop
nop

##input addr in r0, weight addr in r1, output addr in r2###
luti8_f16_last_17817730575518296064_4:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 23
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_last_17817730575518296064_seg_4:
vlsl v10 v0 1
vlsl v11 v1 1
vlsl v12 v2 1
vlsl v13 v3 1
vlsl v14 v4 1
vlsl v15 v5 1
vlsl v16 v6 1
vlsl v17 v7 1
vlsl v18 v8 1
vlsl v19 v9 1
vld0.f16 v20.i0 a10 0 1 v10.i0.3; vld1.f16 v20.i2 a10 0 1 v10.i2.3; cmp.gt p0 r6 0
vld0.f16 v21.i0 a10 0 1 v11.i0.3; vld1.f16 v21.i2 a10 0 1 v11.i2.3
vld0.f16 v22.i0 a10 0 1 v12.i0.3; vld1.f16 v22.i2 a10 0 1 v12.i2.3; sub r6 r6 1
vld0.f16 v23.i0 a10 0 1 v13.i0.3; vld1.f16 v23.i2 a10 0 1 v13.i2.3
vld0.f16 v24.i0 a10 0 1 v14.i0.3; vld1.f16 v24.i2 a10 0 1 v14.i2.3
vld0.f16 v25.i0 a10 0 1 v15.i0.3; vld1.f16 v25.i2 a10 0 1 v15.i2.3
vld0.f16 v26.i0 a10 0 1 v16.i0.3; vld1.f16 v26.i2 a10 0 1 v16.i2.3
vld0.f16 v27.i0 a10 0 1 v17.i0.3; vld1.f16 v27.i2 a10 0 1 v17.i2.3
vld0.f16 v28.i0 a10 0 1 v18.i0.3; vld1.f16 v28.i2 a10 0 1 v18.i2.3
vld0.f16 v29.i0 a10 0 1 v19.i0.3; vld1.f16 v29.i2 a10 0 1 v19.i2.3
vldip0.uint8 v0 a0 8 7; vstip.f16 v20 a1 16 15
vldip0.uint8 v1 a0 8 7; vstip.f16 v21 a1 16 15
vldip0.uint8 v2 a0 8 7; vstip.f16 v22 a1 16 15
vldip0.uint8 v3 a0 8 7; vstip.f16 v23 a1 16 15
vldip0.uint8 v4 a0 8 7; vstip.f16 v24 a1 16 15
vldip0.uint8 v5 a0 8 7; vstip.f16 v25 a1 16 15
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_last_17817730575518296064_seg_4
vldip0.uint8 v7 a0 8 7; vstip.f16 v27 a1 16 15
vldip0.uint8 v8 a0 8 7; vstip.f16 v28 a1 16 15
vldip0.uint8 v9 a0 8 7; vstip.f16 v29 a1 16 15

vlsl v10 v0 1
vlsl v11 v1 1
vlsl v12 v2 1
vlsl v13 v3 1
vlsl v14 v4 1
vlsl v15 v5 1
vlsl v16 v6 1
vlsl v17 v7 1
vlsl v18 v8 1
vlsl v19 v9 1
vld0.f16 v20.i0 a10 0 1 v10.i0.3; vld1.f16 v20.i2 a10 0 1 v10.i2.3
vld0.f16 v21.i0 a10 0 1 v11.i0.3; vld1.f16 v21.i2 a10 0 1 v11.i2.3
vld0.f16 v22.i0 a10 0 1 v12.i0.3; vld1.f16 v22.i2 a10 0 1 v12.i2.3
vld0.f16 v23.i0 a10 0 1 v13.i0.3; vld1.f16 v23.i2 a10 0 1 v13.i2.3
vld0.f16 v24.i0 a10 0 1 v14.i0.3; vld1.f16 v24.i2 a10 0 1 v14.i2.3
vld0.f16 v25.i0 a10 0 1 v15.i0.3; vld1.f16 v25.i2 a10 0 1 v15.i2.3
vld0.f16 v26.i0 a10 0 1 v16.i0.3; vld1.f16 v26.i2 a10 0 1 v16.i2.3
vld0.f16 v27.i0 a10 0 1 v17.i0.3; vld1.f16 v27.i2 a10 0 1 v17.i2.3
vld0.f16 v28.i0 a10 0 1 v18.i0.3; vld1.f16 v28.i2 a10 0 1 v18.i2.3
vld0.f16 v29.i0 a10 0 1 v19.i0.3; vld1.f16 v29.i2 a10 0 1 v19.i2.3
vldip0.uint8 v0 a0 8 7; vstip.f16 v20 a1 16 15
vldip0.uint8 v1 a0 8 7; vstip.f16 v21 a1 16 15
vldip0.uint8 v2 a0 8 7; vstip.f16 v22 a1 16 15
vldip0.uint8 v3 a0 8 7; vstip.f16 v23 a1 16 15
vldip0.uint8 v4 a0 8 7; vstip.f16 v24 a1 16 15
vldip0.uint8 v5 a0 8 7; vstip.f16 v25 a1 16 15
vstip.f16 v26 a1 16 15
vstip.f16 v27 a1 16 15
vstip.f16 v28 a1 16 15
vstip.f16 v29 a1 16 15

vlsl v10 v0 1
vlsl v11 v1 1
vlsl v12 v2 1
vlsl v13 v3 1
vlsl v14 v4 1
vlsl v15 v5 1
nop.1
vld0.f16 v20.i0 a10 0 1 v10.i0.3; vld1.f16 v20.i2 a10 0 1 v10.i2.3
vld0.f16 v21.i0 a10 0 1 v11.i0.3; vld1.f16 v21.i2 a10 0 1 v11.i2.3
vld0.f16 v22.i0 a10 0 1 v12.i0.3; vld1.f16 v22.i2 a10 0 1 v12.i2.3
vld0.f16 v23.i0 a10 0 1 v13.i0.3; vld1.f16 v23.i2 a10 0 1 v13.i2.3
vld0.f16 v24.i0 a10 0 1 v14.i0.3; vld1.f16 v24.i2 a10 0 1 v14.i2.3
vld0.f16 v25.i0 a10 0 1 v15.i0.3; vld1.f16 v25.i2 a10 0 1 v15.i2.3
nop.3
vstip.f16 v20 a1 16 15
vstip.f16 v21 a1 16 15
vstip.f16 v22 a1 16 15
vstip.f16 v23 a1 16 15
vstip.f16 v24 a1 16 15
vstip.f16 v25 a1 16 15

return
nop
nop
nop

