# 1 "fused_lut5_top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_lut5_top.asm"
LIB_FUSED_LUT5_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_lut5_top.asm" 2
# 1 "fused_lut5.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_lut5.asm" 2
fused_lut5:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x58
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x58
mov r13.hi 0x0
mov mbox5.s2 r13
mov r13 mbox0.s4
ld r9 r1 (36* 4)
nop.2
mov r0.lo 0x0
mov r0.hi 0x4000
and r9 r9 0x1
cmp.ne p0 r9 0
or r0 r13 r0
mov.p0 mbox0.s4 r0
cu.wo.extevent0.p0
mov r9.lo (300*16)
mov r9.hi (0x10)
mov r7.lo 0x0
mov r7.hi 0x0
add r9 r9 r7
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0xe000
mov r7.hi 0xc4
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
ld r4 r1 (11* 4)
ld r5 r1 (12* 4)
nop
mov r7.lo 0x8e10
mov r7.hi 0x9
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x8
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
mov r6.lo (300*16)
mov r6.hi (0x10)
mov r7.lo 0x10
mov r7.hi 0x0
add r6 r6 r7
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0x6000
mov r7.hi 0x54
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r6 r7
st r4 r11 0
st r5 r11 4
ld r3 r1 (26* 4)
ld r15 r1 (27* 4)
ld r0 r1 (((15) * 4 * 4) + 13 * 4)
mov r8.lo (200*16)
mov r8.hi (0x10)
add r3 r3 4
addc r15 r15 0
st r9 r8 (1 * 4)
st r6 r8 (4 * 4)
fused_lut5_lg0_batch_loop_start:
bl fused_lut5_lg0
st r3 r8 (16* 4)
st r15 r8 (17* 4)
st r0 r8 (15* 4)
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r0 r8 (15* 4)
ld r9 r8 (1 * 4)
ld r6 r8 (4 * 4)
nop.2
cmp.gt p0 r0 0
sub.p0 r0 r0 1
cmp.gt p1 r0 0
nop.2
b.p1i fused_lut5_lg0_batch_loop_end
nop
nop
nop
ld r3 r8 (16* 4)
ld r15 r8 (17* 4)
nop.4
mov mbox0.s28 r15
ld.nmi r10 r3 0
mov r12 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
ld r4 r11 0
ld r5 r11 4
nop.3
add r4 r4 r10
addc r5 r5 r12
st r4 r11 0
st r5 r11 4
mov r10 0
mov r12 0
mov r7.lo 0x8
mov r7.hi 0x0
add r11 r9 r7
ld r4 r11 0
ld r5 r11 4
nop.3
add r4 r4 r10
addc r5 r5 r12
st r4 r11 0
st r5 r11 4
ld r3 r8 (16* 4)
ld r15 r8 (17* 4)
nop.4
mov mbox0.s28 r15
ld.nmi r10 r3 0
mov r12 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r6 r7
ld r4 r11 0
ld r5 r11 4
nop.3
add r4 r4 r10
addc r5 r5 r12
st r4 r11 0
st r5 r11 4
b.p1 fused_lut5_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_lut5_lg0_batch_loop_end:
ld r11 r1 (36* 4)
ld r9 r1 (37* 4)
ld r13 r1 (38* 4)
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov r4 mbox5.s0
mov r6 mbox5.s1
lsr r11 r11 4
and r11 r11 0x3
cmp.ge p0 r11 0x2
mov r7.lo 0x0
mov r7.hi 0x0
add r9 r9 r7
addc r13 r13 0
mov.p0 mbox0.s28 r13
st.nmi.p0 r0 r9 0
add.p0 r7 r9 4
addc.p0 r11 r13 0
mov.p0 mbox0.s28 r11
st.nmi.p0 r2 r7 0
mov r7.lo 0x168
mov r7.hi 0x0
add r7 r9 r7
addc r13 r13 0
sub r4 r0 r4
subc r6 r2 r6
mov.p0 mbox0.s28 r13
st.nmi.p0 r4 r7 0
st.p0 r13 r8 (45* 4)
st.p0 r7 r8 (44* 4)
return
nop
nop
nop

# 1 "fused_lut5_lg0.asm" 1
fused_lut5_lg0:
## fused_lut5 insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##subfunction:luti8_f16_17817730575518296064_5
##last_eodma_sync:0
##HEAD_CM_BASE
mov r8.lo (200*16)
mov r8.hi (0x10)
##input addr ptr
ld r6 r8 (1 * 4)
##output addr ptr
ld r7 r8 (4 * 4)
##eidma ext low 32bit
ld r0 r8 (0 * 4)
##eodma ext low 32bit
ld r3 r8 (3 * 4)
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
luti8_segment_17817730575518296064_5:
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
bl luti8_f16_17817730575518296064_5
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
b.p0 luti8_segment_17817730575518296064_5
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
bl luti8_f16_17817730575518296064_5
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
bl luti8_f16_last_17817730575518296064_5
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
luti8_f16_17817730575518296064_5:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 394
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_17817730575518296064_seg_5:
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
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_17817730575518296064_seg_5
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
luti8_f16_last_17817730575518296064_5:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 23
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_last_17817730575518296064_seg_5:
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
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_last_17817730575518296064_seg_5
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
# 192 "fused_lut5.asm" 2
# 4 "fused_lut5_top.asm" 2
