# 1 "lib_bb_gp5.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "lib_bb_gp5.asm"
LIB_BB_GP5_MAIN_LABLE :

    bl LIB_FUSED_LUT2_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY2_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY_ROUND_CLIP_CAST_3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_6_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_7_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_65793021889159015_3_TOP_MAIN_LABLE
    nop
    nop
    nop
    return
    nop
    nop
    nop

# 1 "fused_lut2_top.asm" 1
LIB_FUSED_LUT2_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_lut2_top.asm" 2
# 1 "fused_lut2.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_lut2.asm" 2
fused_lut2:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x2b
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x2b
mov r13.hi 0x0
mov mbox5.s2 r13
mov r13 mbox0.s4
ld r9 r1 (36* 4)
nop.2
mov r0.lo 0x0
mov r0.hi 0x8000
and r9 r9 0x1
cmp.ne p0 r9 0
or r0 r13 r0
mov.p0 mbox0.s4 r0
cu.wo.extevent1.p0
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
mov r7.lo 0x8810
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
fused_lut2_lg0_batch_loop_start:
bl fused_lut2_lg0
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
b.p1i fused_lut2_lg0_batch_loop_end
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
b.p1 fused_lut2_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_lut2_lg0_batch_loop_end:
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
mov r7.lo 0xb4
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

# 1 "fused_lut2_lg0.asm" 1
fused_lut2_lg0:
## fused_lut2 insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##subfunction:luti8_f16_17817730575518296064_2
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
luti8_segment_17817730575518296064_2:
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
bl luti8_f16_17817730575518296064_2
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
b.p0 luti8_segment_17817730575518296064_2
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
bl luti8_f16_17817730575518296064_2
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
bl luti8_f16_last_17817730575518296064_2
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
luti8_f16_17817730575518296064_2:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 394
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_17817730575518296064_seg_2:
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
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_17817730575518296064_seg_2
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
luti8_f16_last_17817730575518296064_2:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 23
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_last_17817730575518296064_seg_2:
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
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_last_17817730575518296064_seg_2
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
# 192 "fused_lut2.asm" 2
# 4 "fused_lut2_top.asm" 2
# 33 "lib_bb_gp5.asm" 2
# 1 "fused_multiply2_top.asm" 1
LIB_FUSED_MULTIPLY2_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply2_top.asm" 2
# 1 "fused_multiply2.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply2.asm" 2
fused_multiply2:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x2c
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x2c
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
mov r7.lo 0x2000
mov r7.hi 0x1c
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0x6000
mov r7.hi 0x54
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
mov r7.lo 0xa000
mov r7.hi 0x8c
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
fused_multiply2_lg0_batch_loop_start:
bl fused_multiply2_lg0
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
b.p1i fused_multiply2_lg0_batch_loop_end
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
ld r3 r8 (16* 4)
ld r15 r8 (17* 4)
nop.4
mov mbox0.s28 r15
ld.nmi r10 r3 0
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
b.p1 fused_multiply2_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply2_lg0_batch_loop_end:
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
mov r7.lo 0xb8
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

# 1 "fused_multiply2_lg0.asm" 1
fused_multiply2_lg0:
## fused_multiply2 insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##channel_offset 20
##batch_idx 24
##channel_idx 28
##eidma_ext_addr_hi1 32
##in_tensor_addr 36
##tenosr1/weight_addr 40
##eidma_ext_addr_lo1 44
##in_tensor_addr1 48
##tenosr1/weight_addr1 52
##subfunction:_multiply_tensor_if16_if16_of16_17817730544990124032_2
##last_eodma_sync:0
##HEAD_CM_BASE
mov r8.lo (200*16)
mov r8.hi (0x10)
##input addr ptr
ld r6 r8 (1 * 4)
##output addr ptr
ld r4 r8 (4 * 4)
##eidma ext low 32bit
ld r0 r8 (0 * 4)
##eodma ext low 32bit
ld r3 r8 (3 * 4)
nop
ld r9 r6 0
ld r12 r6 4
ld r7 r6 8
ld r13 r6 12
ld r11 r4 0
ld r15 r4 4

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
mov ibus r11 r3

mov r10.hi 0x0
mov r10.lo 0x2000
or r3 r3 r10
mov ibus r15 r3
or r5 r5 r10
or r6 r6 r10
mov r4 0
mov ibus r4 r5
mov ibus r4 r6

st r9 r8 36
st r7 r8 40
st r0 r8 44
st r12 r8 48
st r13 r8 52
or r3 r0 r10
mov ibus r12 r3
mov ibus r9 r0
ld r0 r8 4
ld r3 r8 8
mov r2 0
mov r6 0
st r2 r8 12
st r6 r8 16

mov r4 0
st r4 r8 32
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=682
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=682 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x7eab eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=682 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2aa
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x2aa eidma_dm_end_addr_lo=0x7eab eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

ld r7 r8 44
ld r9 r8 40
ld r0 r8 4
ld r13 r8 52
ld r2 r8 32
mov r10.lo 0x2000
mov r10.hi 0x0
or r1 r7 r10
mov ibus r13 r1
mov ibus r9 r7

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=682
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=682 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xfd58 eidma_dm_end_addr_lo=0x17c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=682 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2aa
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x10002 eidma_dm_end_addr_lo=0x17c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 32

eidma.ub.cu

ld r7 r8 44
ld r9 r8 36
ld r0 r8 4
ld r13 r8 48
ld r2 r8 12
mov r10.lo 0x2000
mov r10.hi 0x0
or r1 r7 r10
mov ibus r13 r1
mov ibus r9 r7
mov r12 1
st r12 r8 0
_multiply_segment_17817730544990124032_2:
cmp.gt p0 r12 1
nop.2
eidma.wo.cu.p0

and r10 r12 1
cmp.eq p1 r10 0
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=682
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=682 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x7eab eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x7eac eidma_dm_end_addr_lo=0xfd57 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=682 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2aa
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x2aa eidma_dm_end_addr_lo=0x7eab eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x8156 eidma_dm_end_addr_lo=0xfd57 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

ld r7 r8 44
ld r9 r8 40
ld r0 r8 4
ld r13 r8 52
ld r2 r8 32
mov r10.lo 0x2000
mov r10.hi 0x0
or r1 r7 r10
mov ibus r13 r1
mov ibus r9 r7

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=682
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=682 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xfd58 eidma_dm_end_addr_lo=0x17c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x17c04 eidma_dm_end_addr_lo=0x1faaf eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=682 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2aa
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x10002 eidma_dm_end_addr_lo=0x17c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x17eae eidma_dm_end_addr_lo=0x1faaf eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 32

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=682
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=682 loop_num=1 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1fab0 eodma_dm_end_addr_lo=0x27959 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2795a eodma_dm_end_addr_lo=0x2f803 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=682 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2aa
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1fd5a eodma_dm_end_addr_lo=0x27959 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x27c04 eodma_dm_end_addr_lo=0x2f803 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu

cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0x7eac
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x0
mov.p1i r0.hi 0x0
mov.p1 r2.lo 0x795a
mov.p1 r2.hi 0x2
mov.p1i r2.lo 0xfab0
mov.p1i r2.hi 0x1
mov.p1 r1.lo 0x7c04
mov.p1 r1.hi 0x1
mov.p1i r1.lo 0xfd58
mov.p1i r1.hi 0x0
bl _multiply_tensor_if16_if16_of16_17817730544990124032_2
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
ld r0 r8 44
ld r9 r8 36
ld r13 r8 48
ld r2 r8 12
mov r10.lo 0x2000
mov r10.hi 0x0
or r1 r0 r10
mov ibus r13 r1
mov ibus r9 r0
ld r0 r8 4
mov r10.lo 0x70
mov r10.hi 0x0
cmp.lt p0 r12 r10
nop.2
b.p0 _multiply_segment_17817730544990124032_2
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=758
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=758 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x7eac eidma_dm_end_addr_lo=0xfd57 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=758 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2f6
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=21 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x81a2 eidma_dm_end_addr_lo=0xfd57 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=21 cont_data=0 index=0 type=0; mov r10.lo 0x5400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

ld r7 r8 44
ld r9 r8 40
ld r0 r8 4
ld r13 r8 52
ld r2 r8 32
mov r10.lo 0x2000
mov r10.hi 0x0
or r1 r7 r10
mov ibus r13 r1
mov ibus r9 r7

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=758
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=758 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x17c04 eidma_dm_end_addr_lo=0x1faaf eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=758 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2f6
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=21 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x17efa eidma_dm_end_addr_lo=0x1faaf eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=21 cont_data=0 index=0 type=0; mov r10.lo 0x5400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 32

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=682
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=682 loop_num=1 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1fab0 eodma_dm_end_addr_lo=0x27959 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=682 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2aa
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1fd5a eodma_dm_end_addr_lo=0x27959 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x0
mov r0.hi 0x0
mov r2.lo 0xfab0
mov r2.hi 0x1
mov r1.lo 0xfd58
mov r1.hi 0x0
bl _multiply_tensor_if16_if16_of16_17817730544990124032_2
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

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=758
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=758 loop_num=1 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2795a eodma_dm_end_addr_lo=0x2f803 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=758 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x2f6
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=21 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x27c50 eodma_dm_end_addr_lo=0x2f803 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=21 cont_data=0 index=0 type=0; mov r10.lo 0x5400
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x7eac
mov r0.hi 0x0
mov r2.lo 0x795a
mov r2.hi 0x2
mov r1.lo 0x7c04
mov r1.hi 0x1
bl _multiply_tensor_if16_if16_of16_17817730544990124032_last_2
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

##tensor2/weight(the same dim as input) in r1
##input addr in r0, output addr in r2
_multiply_tensor_if16_if16_of16_17817730544990124032_2:
mov a0 r0
mov a1 r1
vldip0.f16 v0 a0 16 15; vldip1.f16 v10 a1 16 15; mov a2 r2
vldip0.f16 v1 a0 16 15; vldip1.f16 v11 a1 16 15; mov r10.lo 0x1f
vldip0.f16 v2 a0 16 15; vldip1.f16 v12 a1 16 15; mov r10.hi 0x0
vldip0.f16 v3 a0 16 15; vldip1.f16 v13 a1 16 15; mov vpp0 r10
vldip0.f16 v4 a0 16 15; vldip1.f16 v14 a1 16 15; mov r6.lo 0xc8
vldip0.f16 v5 a0 16 15; vldip1.f16 v15 a1 16 15; mov r6.hi 0x0
vldip0.f16 v6 a0 16 15; vldip1.f16 v16 a1 16 15
vldip0.f16 v7 a0 16 15; vldip1.f16 v17 a1 16 15
vldip0.f16 v8 a0 16 15; vldip1.f16 v18 a1 16 15
vldip0.f16 v9 a0 16 15; vldip1.f16 v19 a1 16 15

_multiply_tensor_if16_if16_of16_17817730544990124032_segment_2:
vldip0.f16 v0 a0 16 15; vldip1.f16 v10 a1 16 15; vmul.f16 v20 v0 v10; cmp.gt p0 r6 0
vldip0.f16 v1 a0 16 15; vldip1.f16 v11 a1 16 15; vmul.f16 v21 v1 v11
vldip0.f16 v2 a0 16 15; vldip1.f16 v12 a1 16 15; vmul.f16 v22 v2 v12
vldip0.f16 v3 a0 16 15; vldip1.f16 v13 a1 16 15; vmul.f16 v23 v3 v13
vldip0.f16 v4 a0 16 15; vldip1.f16 v14 a1 16 15; vmul.f16 v24 v4 v14
vldip0.f16 v5 a0 16 15; vldip1.f16 v15 a1 16 15; vmul.f16 v25 v5 v15
vldip0.f16 v6 a0 16 15; vldip1.f16 v16 a1 16 15; vmul.f16 v26 v6 v16
vldip0.f16 v7 a0 16 15; vldip1.f16 v17 a1 16 15; vmul.f16 v27 v7 v17
vldip0.f16 v8 a0 16 15; vldip1.f16 v18 a1 16 15; vmul.f16 v28 v8 v18
vldip0.f16 v9 a0 16 15; vldip1.f16 v19 a1 16 15; vmul.f16 v29 v9 v19
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15
vstip.f16 v26 a2 16 15; b.p0 _multiply_tensor_if16_if16_of16_17817730544990124032_segment_2
vstip.f16 v27 a2 16 15; sub r6 r6 1
vstip.f16 v28 a2 16 15
vstip.f16 v29 a2 16 15

vldip0.f16 v0 a0 16 15; vldip1.f16 v10 a1 16 15; vmul.f16 v20 v0 v10
vldip0.f16 v1 a0 16 15; vldip1.f16 v11 a1 16 15; vmul.f16 v21 v1 v11
vldip0.f16 v2 a0 16 15; vldip1.f16 v12 a1 16 15; vmul.f16 v22 v2 v12
vldip0.f16 v3 a0 16 15; vldip1.f16 v13 a1 16 15; vmul.f16 v23 v3 v13
vldip0.f16 v4 a0 16 15; vldip1.f16 v14 a1 16 15; vmul.f16 v24 v4 v14
vldip0.f16 v5 a0 16 15; vldip1.f16 v15 a1 16 15; vmul.f16 v25 v5 v15
vld0.f16 v6 a0 0 9; vld1.f16 v16 a1 0 9; vmul.f16 v26 v6 v16
vmul.f16 v27 v7 v17
vmul.f16 v28 v8 v18
vmul.f16 v29 v9 v19
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15
vstip.f16 v26 a2 16 15
vstip.f16 v27 a2 16 15
vstip.f16 v28 a2 16 15
vstip.f16 v29 a2 16 15

vmul.f16 v20 v0 v10
vmul.f16 v21 v1 v11
vmul.f16 v22 v2 v12
vmul.f16 v23 v3 v13
vmul.f16 v24 v4 v14
vmul.f16 v25 v5 v15
vmul.f16 v26 v6 v16
nop.3
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15
vst.f16 v26 a2 0 9

return
nop
nop
nop

##tensor2/weight(the same dim as input) in r1
##input addr in r0, output addr in r2
_multiply_tensor_if16_if16_of16_17817730544990124032_last_2:
mov a0 r0
mov a1 r1
vldip0.f16 v0 a0 16 15; vldip1.f16 v10 a1 16 15; mov a2 r2
vldip0.f16 v1 a0 16 15; vldip1.f16 v11 a1 16 15; mov r10.lo 0x7
vldip0.f16 v2 a0 16 15; vldip1.f16 v12 a1 16 15; mov r10.hi 0x0
vldip0.f16 v3 a0 16 15; vldip1.f16 v13 a1 16 15; mov vpp0 r10
vldip0.f16 v4 a0 16 15; vldip1.f16 v14 a1 16 15; mov r6.lo 0x89
vldip0.f16 v5 a0 16 15; vldip1.f16 v15 a1 16 15; mov r6.hi 0x0
vldip0.f16 v6 a0 16 15; vldip1.f16 v16 a1 16 15
vldip0.f16 v7 a0 16 15; vldip1.f16 v17 a1 16 15
vldip0.f16 v8 a0 16 15; vldip1.f16 v18 a1 16 15
vldip0.f16 v9 a0 16 15; vldip1.f16 v19 a1 16 15

_multiply_tensor_if16_if16_of16_17817730544990124032_last_segment_2:
vldip0.f16 v0 a0 16 15; vldip1.f16 v10 a1 16 15; vmul.f16 v20 v0 v10; cmp.gt p0 r6 0
vldip0.f16 v1 a0 16 15; vldip1.f16 v11 a1 16 15; vmul.f16 v21 v1 v11
vldip0.f16 v2 a0 16 15; vldip1.f16 v12 a1 16 15; vmul.f16 v22 v2 v12
vldip0.f16 v3 a0 16 15; vldip1.f16 v13 a1 16 15; vmul.f16 v23 v3 v13
vldip0.f16 v4 a0 16 15; vldip1.f16 v14 a1 16 15; vmul.f16 v24 v4 v14
vldip0.f16 v5 a0 16 15; vldip1.f16 v15 a1 16 15; vmul.f16 v25 v5 v15
vldip0.f16 v6 a0 16 15; vldip1.f16 v16 a1 16 15; vmul.f16 v26 v6 v16
vldip0.f16 v7 a0 16 15; vldip1.f16 v17 a1 16 15; vmul.f16 v27 v7 v17
vldip0.f16 v8 a0 16 15; vldip1.f16 v18 a1 16 15; vmul.f16 v28 v8 v18
vldip0.f16 v9 a0 16 15; vldip1.f16 v19 a1 16 15; vmul.f16 v29 v9 v19
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15
vstip.f16 v26 a2 16 15; b.p0 _multiply_tensor_if16_if16_of16_17817730544990124032_last_segment_2
vstip.f16 v27 a2 16 15; sub r6 r6 1
vstip.f16 v28 a2 16 15
vstip.f16 v29 a2 16 15

vldip0.f16 v0 a0 16 15; vldip1.f16 v10 a1 16 15; vmul.f16 v20 v0 v10
vld0.f16 v1 a0 0 5; vld1.f16 v11 a1 0 5; vmul.f16 v21 v1 v11
vmul.f16 v22 v2 v12
vmul.f16 v23 v3 v13
vmul.f16 v24 v4 v14
vmul.f16 v25 v5 v15
vmul.f16 v26 v6 v16
vmul.f16 v27 v7 v17
vmul.f16 v28 v8 v18
vmul.f16 v29 v9 v19
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15
vstip.f16 v26 a2 16 15
vstip.f16 v27 a2 16 15
vstip.f16 v28 a2 16 15
vstip.f16 v29 a2 16 15

vmul.f16 v20 v0 v10
vmul.f16 v21 v1 v11
nop.8
vstip.f16 v20 a2 16 15
vst.f16 v21 a2 0 5

return
nop
nop
nop
# 196 "fused_multiply2.asm" 2
# 4 "fused_multiply2_top.asm" 2
# 34 "lib_bb_gp5.asm" 2
# 1 "fused_multiply_round_clip_cast_3_top.asm" 1
LIB_FUSED_MULTIPLY_ROUND_CLIP_CAST_3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_round_clip_cast_3_top.asm" 2
# 1 "fused_multiply_round_clip_cast_3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_round_clip_cast_3.asm" 2
fused_multiply_round_clip_cast_3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x2d
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x2d
mov r13.hi 0x0
mov mbox5.s2 r13
mov r13 mbox0.s4
ld r9 r1 (36* 4)
nop.2
mov r0.lo 0x0
mov r0.hi 0x8000
and r9 r9 0x1
cmp.ne p0 r9 0
or r0 r13 r0
mov.p0 mbox0.s4 r0
cu.wo.extevent1.p0
mov r9.lo (300*16)
mov r9.hi (0x10)
mov r7.lo 0x0
mov r7.hi 0x0
add r9 r9 r7
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0xa000
mov r7.hi 0x8c
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
mov r6.lo (300*16)
mov r6.hi (0x10)
mov r7.lo 0x8
mov r7.hi 0x0
add r6 r6 r7
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0x2000
mov r7.hi 0x1c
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
fused_multiply_round_clip_cast_3_lg0_batch_loop_start:
bl fused_multiply_round_clip_cast_3_lg0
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
b.p1i fused_multiply_round_clip_cast_3_lg0_batch_loop_end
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
b.p1 fused_multiply_round_clip_cast_3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_round_clip_cast_3_lg0_batch_loop_end:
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
mov r7.lo 0xbc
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

# 1 "fused_multiply_round_clip_cast_3_lg0.asm" 1
fused_multiply_round_clip_cast_3_lg0:
## fused_multiply_round_clip_cast_3 insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##channel_offset 20
##batch_idx 24
##channel_idx 28
##eidma_ext_addr_hi1 32
##in_tensor_addr 36
##tenosr1/weight_addr 40
##eidma_ext_addr_lo1 44
##in_tensor_addr1 48
##tenosr1/weight_addr1 52
##subfunction:_multiply_constant_clip_0_if16_if16_oint8_17817730571753988096
##last_eodma_sync:0
##HEAD_CM_BASE
mov r8.lo (200*16)
mov r8.hi (0x10)
##input addr ptr
ld r6 r8 (1 * 4)
##output addr ptr
ld r4 r8 (4 * 4)
##eidma ext low 32bit
ld r0 r8 (0 * 4)
##eodma ext low 32bit
ld r3 r8 (3 * 4)
nop
ld r9 r6 0
ld r12 r6 4
ld r11 r4 0
ld r15 r4 4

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
mov ibus r11 r3

mov r10.hi 0x0
mov r10.lo 0x2000
or r3 r3 r10
mov ibus r15 r3
or r5 r5 r10
or r6 r6 r10
mov r4 0
mov ibus r4 r5
mov ibus r4 r6

or r3 r0 r10
mov ibus r12 r3
mov ibus r9 r0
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
eidma_ext_dist ext_dist=1024 loop_num=62 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xf803 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=62 cont_data=0 index=0 type=0; mov r10.lo 0xf800
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
_multiply_segment_17817730571753988096:
cmp.gt p0 r12 1
nop.2
eidma.wo.cu.p0

and r10 r12 1
cmp.eq p1 r10 0
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=62 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xf803 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xf804 eidma_dm_end_addr_lo=0x1f007 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=62 cont_data=0 index=0 type=0; mov r10.lo 0xf800
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1f008 eodma_dm_end_addr_lo=0x26c07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x26c08 eodma_dm_end_addr_lo=0x2e807 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu

cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0xf804
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x0
mov.p1i r0.hi 0x0
mov.p1 r2.lo 0x6c08
mov.p1 r2.hi 0x2
mov.p1i r2.lo 0xf008
mov.p1i r2.hi 0x1
vmov v14.e0 0x481a
vmov v30.e0 0xd800
vmov v30.e1 0x57f0
bl _multiply_constant_clip_0_if16_if16_oint8_17817730571753988096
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
mov r10.lo 0x39
mov r10.hi 0x0
cmp.lt p0 r12 r10
nop.2
b.p0 _multiply_segment_17817730571753988096
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=4 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xf803 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=4 cont_data=0 index=0 type=0; mov r10.lo 0x1000
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x26c08 eodma_dm_end_addr_lo=0x2e807 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0xf804
mov r0.hi 0x0
mov r2.lo 0x6c08
mov r2.hi 0x2
vmov v14.e0 0x481a
vmov v30.e0 0xd800
vmov v30.e1 0x57f0
bl _multiply_constant_clip_0_if16_if16_oint8_17817730571753988096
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
eodma_ext_dist ext_dist=1024 loop_num=2 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1f008 eodma_dm_end_addr_lo=0x26c07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=2 cont_data=0 index=0 type=0; mov r10.lo 0x800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x0
mov r0.hi 0x0
mov r2.lo 0xf008
mov r2.hi 0x1
vmov v14.e0 0x481a
vmov v30.e0 0xd800
vmov v30.e1 0x57f0
bl _multiply_constant_clip_0_if16_if16_oint8_17817730571753988096_last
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

##input addr in r0, output addr in r2, constanst in v14.e0, clip_min/clip_max in v30
_multiply_constant_clip_0_if16_if16_oint8_17817730571753988096:
mov a0 r0
vldip0.f16 v0 a0 16 15; set eptr0 0 0 1 0; mov a2 r2
vldip0.f16 v1 a0 16 15; set eptr1 1 1 1 1
vldip0.f16 v2 a0 16 15
vldip0.f16 v3 a0 16 15
vldip0.f16 v4 a0 16 15; mov r6.lo 0x18a
vldip0.f16 v5 a0 16 15; mov r6.hi 0x0
vldip0.f16 v6 a0 16 15
vldip0.f16 v7 a0 16 15
vldip0.f16 v8 a0 16 15
vldip0.f16 v9 a0 16 15

_multiply_constant_clip_0_if16_if16_oint8_17817730571753988096_segment:
vldip0.f16 v0 a0 16 15; vmul.f16 v20 v14.eptr0 v0
vldip0.f16 v1 a0 16 15; vmul.f16 v21 v14.eptr0 v1
vldip0.f16 v2 a0 16 15; vmul.f16 v22 v14.eptr0 v2
vldip0.f16 v3 a0 16 15; vmul.f16 v23 v14.eptr0 v3
vldip0.f16 v4 a0 16 15; vmul.f16 v24 v14.eptr0 v4
vldip0.f16 v5 a0 16 15; vmul.f16 v25 v14.eptr0 v5
vldip0.f16 v6 a0 16 15; vmul.f16 v26 v14.eptr0 v6
vldip0.f16 v7 a0 16 15; vmul.f16 v27 v14.eptr0 v7
vldip0.f16 v8 a0 16 15; vmul.f16 v28 v14.eptr0 v8
vldip0.f16 v9 a0 16 15; vmul.f16 v29 v14.eptr0 v9
vmax.f16 vacc0 v20 v30.eptr0
vmax.f16 vacc1 v21 v30.eptr0
vmin.f16 v20 vacc0 v30.eptr1
vmax.f16 vacc2 v22 v30.eptr0
vmin.f16 v21 vacc1 v30.eptr1
vmax.f16 vacc3 v23 v30.eptr0
vmin.f16 v22 vacc2 v30.eptr1
vmax.f16 vacc0 v24 v30.eptr0
vmin.f16 v23 vacc3 v30.eptr1
vmax.f16 vacc1 v25 v30.eptr0
vmin.f16 v24 vacc0 v30.eptr1
vmax.f16 vacc2 v26 v30.eptr0
vmin.f16 v25 vacc1 v30.eptr1
vmax.f16 vacc3 v27 v30.eptr0
vmin.f16 v26 vacc2 v30.eptr1
vmax.f16 vacc0 v28 v30.eptr0
vmin.f16 v27 vacc3 v30.eptr1
vmax.f16 vacc1 v29 v30.eptr0
vmin.f16 v28 vacc0 v30.eptr1
vmin.f16 v29 vacc1 v30.eptr1
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vstip.int8 v20 a2 8 7; vint.round v27 v27 0; cmp.gt p0 r6 0
vstip.int8 v21 a2 8 7; vint.round v28 v28 0
vstip.int8 v22 a2 8 7; vint.round v29 v29 0
vstip.int8 v23 a2 8 7
vstip.int8 v24 a2 8 7
vstip.int8 v25 a2 8 7
vstip.int8 v26 a2 8 7; b.p0 _multiply_constant_clip_0_if16_if16_oint8_17817730571753988096_segment
vstip.int8 v27 a2 8 7; sub r6 r6 1
vstip.int8 v28 a2 8 7
vstip.int8 v29 a2 8 7

vldip0.f16 v0 a0 16 15; vmul.f16 v20 v14.eptr0 v0
vldip0.f16 v1 a0 16 15; vmul.f16 v21 v14.eptr0 v1
vldip0.f16 v2 a0 16 15; vmul.f16 v22 v14.eptr0 v2
vldip0.f16 v3 a0 16 15; vmul.f16 v23 v14.eptr0 v3
vldip0.f16 v4 a0 16 15; vmul.f16 v24 v14.eptr0 v4
vldip0.f16 v5 a0 16 15; vmul.f16 v25 v14.eptr0 v5
vldip0.f16 v6 a0 16 15; vmul.f16 v26 v14.eptr0 v6
vldip0.f16 v7 a0 16 15; vmul.f16 v27 v14.eptr0 v7
vmul.f16 v28 v14.eptr0 v8
vmul.f16 v29 v14.eptr0 v9
vmax.f16 vacc0 v20 v30.eptr0
vmax.f16 vacc1 v21 v30.eptr0
vmin.f16 v20 vacc0 v30.eptr1
vmax.f16 vacc2 v22 v30.eptr0
vmin.f16 v21 vacc1 v30.eptr1
vmax.f16 vacc3 v23 v30.eptr0
vmin.f16 v22 vacc2 v30.eptr1
vmax.f16 vacc0 v24 v30.eptr0
vmin.f16 v23 vacc3 v30.eptr1
vmax.f16 vacc1 v25 v30.eptr0
vmin.f16 v24 vacc0 v30.eptr1
vmax.f16 vacc2 v26 v30.eptr0
vmin.f16 v25 vacc1 v30.eptr1
vmax.f16 vacc3 v27 v30.eptr0
vmin.f16 v26 vacc2 v30.eptr1
vmax.f16 vacc0 v28 v30.eptr0
vmin.f16 v27 vacc3 v30.eptr1
vmax.f16 vacc1 v29 v30.eptr0
vmin.f16 v28 vacc0 v30.eptr1
vmin.f16 v29 vacc1 v30.eptr1
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vstip.int8 v20 a2 8 7; vint.round v27 v27 0
vstip.int8 v21 a2 8 7; vint.round v28 v28 0
vstip.int8 v22 a2 8 7; vint.round v29 v29 0
vstip.int8 v23 a2 8 7
vstip.int8 v24 a2 8 7
vstip.int8 v25 a2 8 7
vstip.int8 v26 a2 8 7
vstip.int8 v27 a2 8 7
vstip.int8 v28 a2 8 7
vstip.int8 v29 a2 8 7

vmul.f16 v20 v14.eptr0 v0
vmul.f16 v21 v14.eptr0 v1
vmul.f16 v22 v14.eptr0 v2
vmul.f16 v23 v14.eptr0 v3
vmul.f16 v24 v14.eptr0 v4
vmul.f16 v25 v14.eptr0 v5
vmul.f16 v26 v14.eptr0 v6
vmul.f16 v27 v14.eptr0 v7
nop.2
vmax.f16 vacc0 v20 v30.eptr0
vmax.f16 vacc1 v21 v30.eptr0
vmin.f16 v20 vacc0 v30.eptr1
vmax.f16 vacc2 v22 v30.eptr0
vmin.f16 v21 vacc1 v30.eptr1
vmax.f16 vacc3 v23 v30.eptr0
vmin.f16 v22 vacc2 v30.eptr1
vmax.f16 vacc0 v24 v30.eptr0
vmin.f16 v23 vacc3 v30.eptr1
vmax.f16 vacc1 v25 v30.eptr0
vmin.f16 v24 vacc0 v30.eptr1
vmax.f16 vacc2 v26 v30.eptr0
vmin.f16 v25 vacc1 v30.eptr1
vmax.f16 vacc3 v27 v30.eptr0
vmin.f16 v26 vacc2 v30.eptr1
vmin.f16 v27 vacc3 v30.eptr1
nop.2
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vstip.int8 v20 a2 8 7; vint.round v27 v27 0
vstip.int8 v21 a2 8 7
vstip.int8 v22 a2 8 7
vstip.int8 v23 a2 8 7
vstip.int8 v24 a2 8 7
vstip.int8 v25 a2 8 7
vstip.int8 v26 a2 8 7
vstip.int8 v27 a2 8 7

return
nop
nop
nop

##input addr in r0, output addr in r2, constanst in v14.e0, clip_min/clip_max in v30
_multiply_constant_clip_0_if16_if16_oint8_17817730571753988096_last:
mov a0 r0
vldip0.f16 v0 a0 16 15; set eptr0 0 0 1 0; mov a2 r2
vldip0.f16 v1 a0 16 15; set eptr1 1 1 1 1
vldip0.f16 v2 a0 16 15
vldip0.f16 v3 a0 16 15
vldip0.f16 v4 a0 16 15; mov r6.lo 0x17
vldip0.f16 v5 a0 16 15; mov r6.hi 0x0
vldip0.f16 v6 a0 16 15
vldip0.f16 v7 a0 16 15
vldip0.f16 v8 a0 16 15
vldip0.f16 v9 a0 16 15

_multiply_constant_clip_0_if16_if16_oint8_17817730571753988096_last_segment:
vldip0.f16 v0 a0 16 15; vmul.f16 v20 v14.eptr0 v0
vldip0.f16 v1 a0 16 15; vmul.f16 v21 v14.eptr0 v1
vldip0.f16 v2 a0 16 15; vmul.f16 v22 v14.eptr0 v2
vldip0.f16 v3 a0 16 15; vmul.f16 v23 v14.eptr0 v3
vldip0.f16 v4 a0 16 15; vmul.f16 v24 v14.eptr0 v4
vldip0.f16 v5 a0 16 15; vmul.f16 v25 v14.eptr0 v5
vldip0.f16 v6 a0 16 15; vmul.f16 v26 v14.eptr0 v6
vldip0.f16 v7 a0 16 15; vmul.f16 v27 v14.eptr0 v7
vldip0.f16 v8 a0 16 15; vmul.f16 v28 v14.eptr0 v8
vldip0.f16 v9 a0 16 15; vmul.f16 v29 v14.eptr0 v9
vmax.f16 vacc0 v20 v30.eptr0
vmax.f16 vacc1 v21 v30.eptr0
vmin.f16 v20 vacc0 v30.eptr1
vmax.f16 vacc2 v22 v30.eptr0
vmin.f16 v21 vacc1 v30.eptr1
vmax.f16 vacc3 v23 v30.eptr0
vmin.f16 v22 vacc2 v30.eptr1
vmax.f16 vacc0 v24 v30.eptr0
vmin.f16 v23 vacc3 v30.eptr1
vmax.f16 vacc1 v25 v30.eptr0
vmin.f16 v24 vacc0 v30.eptr1
vmax.f16 vacc2 v26 v30.eptr0
vmin.f16 v25 vacc1 v30.eptr1
vmax.f16 vacc3 v27 v30.eptr0
vmin.f16 v26 vacc2 v30.eptr1
vmax.f16 vacc0 v28 v30.eptr0
vmin.f16 v27 vacc3 v30.eptr1
vmax.f16 vacc1 v29 v30.eptr0
vmin.f16 v28 vacc0 v30.eptr1
vmin.f16 v29 vacc1 v30.eptr1
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vstip.int8 v20 a2 8 7; vint.round v27 v27 0; cmp.gt p0 r6 0
vstip.int8 v21 a2 8 7; vint.round v28 v28 0
vstip.int8 v22 a2 8 7; vint.round v29 v29 0
vstip.int8 v23 a2 8 7
vstip.int8 v24 a2 8 7
vstip.int8 v25 a2 8 7
vstip.int8 v26 a2 8 7; b.p0 _multiply_constant_clip_0_if16_if16_oint8_17817730571753988096_last_segment
vstip.int8 v27 a2 8 7; sub r6 r6 1
vstip.int8 v28 a2 8 7
vstip.int8 v29 a2 8 7

vldip0.f16 v0 a0 16 15; vmul.f16 v20 v14.eptr0 v0
vldip0.f16 v1 a0 16 15; vmul.f16 v21 v14.eptr0 v1
vldip0.f16 v2 a0 16 15; vmul.f16 v22 v14.eptr0 v2
vldip0.f16 v3 a0 16 15; vmul.f16 v23 v14.eptr0 v3
vldip0.f16 v4 a0 16 15; vmul.f16 v24 v14.eptr0 v4
vldip0.f16 v5 a0 16 15; vmul.f16 v25 v14.eptr0 v5
vmul.f16 v26 v14.eptr0 v6
vmul.f16 v27 v14.eptr0 v7
vmul.f16 v28 v14.eptr0 v8
vmul.f16 v29 v14.eptr0 v9
vmax.f16 vacc0 v20 v30.eptr0
vmax.f16 vacc1 v21 v30.eptr0
vmin.f16 v20 vacc0 v30.eptr1
vmax.f16 vacc2 v22 v30.eptr0
vmin.f16 v21 vacc1 v30.eptr1
vmax.f16 vacc3 v23 v30.eptr0
vmin.f16 v22 vacc2 v30.eptr1
vmax.f16 vacc0 v24 v30.eptr0
vmin.f16 v23 vacc3 v30.eptr1
vmax.f16 vacc1 v25 v30.eptr0
vmin.f16 v24 vacc0 v30.eptr1
vmax.f16 vacc2 v26 v30.eptr0
vmin.f16 v25 vacc1 v30.eptr1
vmax.f16 vacc3 v27 v30.eptr0
vmin.f16 v26 vacc2 v30.eptr1
vmax.f16 vacc0 v28 v30.eptr0
vmin.f16 v27 vacc3 v30.eptr1
vmax.f16 vacc1 v29 v30.eptr0
vmin.f16 v28 vacc0 v30.eptr1
vmin.f16 v29 vacc1 v30.eptr1
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vstip.int8 v20 a2 8 7; vint.round v27 v27 0
vstip.int8 v21 a2 8 7; vint.round v28 v28 0
vstip.int8 v22 a2 8 7; vint.round v29 v29 0
vstip.int8 v23 a2 8 7
vstip.int8 v24 a2 8 7
vstip.int8 v25 a2 8 7
vstip.int8 v26 a2 8 7
vstip.int8 v27 a2 8 7
vstip.int8 v28 a2 8 7
vstip.int8 v29 a2 8 7

vmul.f16 v20 v14.eptr0 v0
vmul.f16 v21 v14.eptr0 v1
vmul.f16 v22 v14.eptr0 v2
vmul.f16 v23 v14.eptr0 v3
vmul.f16 v24 v14.eptr0 v4
vmul.f16 v25 v14.eptr0 v5
nop.4
vmax.f16 vacc0 v20 v30.eptr0
vmax.f16 vacc1 v21 v30.eptr0
vmin.f16 v20 vacc0 v30.eptr1
vmax.f16 vacc2 v22 v30.eptr0
vmin.f16 v21 vacc1 v30.eptr1
vmax.f16 vacc3 v23 v30.eptr0
vmin.f16 v22 vacc2 v30.eptr1
vmax.f16 vacc0 v24 v30.eptr0
vmin.f16 v23 vacc3 v30.eptr1
vmax.f16 vacc1 v25 v30.eptr0
vmin.f16 v24 vacc0 v30.eptr1
vmin.f16 v25 vacc1 v30.eptr1
nop.4
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
nop.1
vstip.int8 v20 a2 8 7
vstip.int8 v21 a2 8 7
vstip.int8 v22 a2 8 7
vstip.int8 v23 a2 8 7
vstip.int8 v24 a2 8 7
vstip.int8 v25 a2 8 7

return
nop
nop
nop
# 168 "fused_multiply_round_clip_cast_3.asm" 2
# 4 "fused_multiply_round_clip_cast_3_top.asm" 2
# 35 "lib_bb_gp5.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_6_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x2e
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x2e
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
mov r7.lo 0x2000
mov r7.hi 0x1c
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
mov r6.lo (300*16)
mov r6.hi (0x10)
mov r7.lo 0x8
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0_batch_loop_end:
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
mov r7.lo 0xc0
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6 insts
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4 0x0
st r4 r8 (18* 4)
st r4 r8 (19* 4)
st r4 r8 (20* 4)
st r4 r8 (21* 4)
st r4 r8 (22* 4)
st r4 r8 (23* 4)
st r4 r8 (39* 4)

## c_tile
## tile=1
## ld_info filter arg=['p157'] ##
## ld_info com_w=[4] max_obuf=[4] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x3d40
mov r2.hi 0x4
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
mov r2.lo 0
mov r2.hi 0
cmp.eq p0 r2 1
mov.p0 r6.lo 0x0
mov.p0 r6.hi 0x3000
xor.p0 r3 r3 r6
mov.p0 r2.lo 0x0
mov.p0 r2.hi 0x0
add.p0 r4 r2 r4
mov.p0 ibus r4 r3
ewdma_mask_len.p0 ewdma_mask_total_line=0 unused_mask_num=0
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_addr ewdma_dm_burst_addr=0x2940
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=864 cb=1 ewdma_total_line=1728 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p158', 'p159', 'p160', 'constant_prelu_slope_102', 'constant_prelu_rshift_11', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[4] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x4590
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x293f ebdma_dm_start_addr=0x2910
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x293f ebdma_dm_start_addr=0x2910
ebdma_dm_addr ebdma_dm_burst_addr=0x2910
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=48 cb=1 ebdma_total_line=48 wo_bdma=0



## tile=1

## tile=1
##------ wdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer0_6_202:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_259_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_220_6
nop
nop
nop
ELSE_LABEL1_259_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_220_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_6_202
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_10_6_203:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=33 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 29
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x840
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc600
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x840
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_addr odma_dm_burst_addr=0xc600
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_addr eodma_dm_burst_addr=0xc600
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_10_6_204:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_260_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_221_6
nop
nop
nop
ELSE_LABEL1_260_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_221_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_6_204
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_10_6_203
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0xd1
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0xd2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_20_6_205:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_261_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_222_6
nop
nop
nop
ELSE_LABEL1_261_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_222_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_6_205
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=3

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer_10_6_206:


## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=34 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7440
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x83c
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc5a0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x83c
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_addr odma_dm_burst_addr=0xc5a0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7680
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_addr eodma_dm_burst_addr=0xc5a0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_30_6_207:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_262_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_223_6
nop
nop
nop
ELSE_LABEL1_262_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_223_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_6_207
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer_40_6_208:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=34 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r11 r12 r11
 mov r12.lo 7469
 mov r12.hi 0
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xcbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xcbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x880
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xcc00
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xcbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xcbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x880
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xcc00
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x107ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xcc00
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x107ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xcc00
odma_dm_addr odma_dm_burst_addr=0xcc00
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r11 r12 r11
 mov r12.lo 7710
 mov r12.hi 0
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x107ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xcc00
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x107ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xcc00
eodma_dm_addr eodma_dm_burst_addr=0xcc00
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_c_outer_40_6_209:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_263_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_224_6
nop
nop
nop
ELSE_LABEL1_263_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_224_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_6_209
add.p0i r4 r4 1
st.p0i r4 r8 (20* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_40_6_208
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=34 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7649
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x83c
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc5a0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x83c
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_addr odma_dm_burst_addr=0xc5a0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7890
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_addr eodma_dm_burst_addr=0xc5a0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_50_6_210:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_264_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_225_6
nop
nop
nop
ELSE_LABEL1_264_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_225_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_6_210
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer_10_6_206
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x7710
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x7800
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_60_6_211:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_265_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_226_6
nop
nop
nop
ELSE_LABEL1_265_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_226_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_6_211
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_70_6_212:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=33 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30509
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x840
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc600
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x840
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_addr odma_dm_burst_addr=0xc600
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30750
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_addr eodma_dm_burst_addr=0xc600
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_70_6_213:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_266_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_227_6
nop
nop
nop
ELSE_LABEL1_266_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_227_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_6_213
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_70_6_212
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x77e1
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x78d2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_80_6_214:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_267_6
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_228_6
nop
nop
nop
ELSE_LABEL1_267_6:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_228_6:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_6_214
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6_top.asm" 2
# 36 "lib_bb_gp5.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_7_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x2f
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x2f
mov r13.hi 0x0
mov mbox5.s2 r13
mov r13 mbox0.s4
ld r9 r1 (36* 4)
nop.2
mov r0.lo 0x0
mov r0.hi 0x8000
and r9 r9 0x1
cmp.ne p0 r9 0
or r0 r13 r0
mov.p0 mbox0.s4 r0
cu.wo.extevent1.p0
mov r9.lo (300*16)
mov r9.hi (0x10)
mov r7.lo 0x0
mov r7.hi 0x0
add r9 r9 r7
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0x6000
mov r7.hi 0x54
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
mov r6.lo (300*16)
mov r6.hi (0x10)
mov r7.lo 0x8
mov r7.hi 0x0
add r6 r6 r7
ld r4 r1 (((15) * 4 * 4) + 16 * 4)
ld r5 r1 (((15) * 4 * 4) + 17 * 4)
nop
mov r7.lo 0xa000
mov r7.hi 0x8c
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0_batch_loop_end:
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
mov r7.lo 0xc4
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7 insts
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4 0x0
st r4 r8 (18* 4)
st r4 r8 (19* 4)
st r4 r8 (20* 4)
st r4 r8 (21* 4)
st r4 r8 (22* 4)
st r4 r8 (23* 4)
st r4 r8 (39* 4)

## c_tile
## tile=1
## ld_info filter arg=['p161'] ##
## ld_info com_w=[4] max_obuf=[4] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xa940
mov r2.hi 0x4
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
mov r2.lo 0
mov r2.hi 0
cmp.eq p0 r2 1
mov.p0 r6.lo 0x0
mov.p0 r6.hi 0x3000
xor.p0 r3 r3 r6
mov.p0 r2.lo 0x0
mov.p0 r2.hi 0x0
add.p0 r4 r2 r4
mov.p0 ibus r4 r3
ewdma_mask_len.p0 ewdma_mask_total_line=0 unused_mask_num=0
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_addr ewdma_dm_burst_addr=0x2940
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=864 cb=1 ewdma_total_line=1728 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p162', 'p163', 'p164', 'constant_prelu_slope_102', 'constant_prelu_rshift_11', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[4] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x4890
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x293f ebdma_dm_start_addr=0x2910
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x293f ebdma_dm_start_addr=0x2910
ebdma_dm_addr ebdma_dm_burst_addr=0x2910
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=48 cb=1 ebdma_total_line=48 wo_bdma=0



## tile=1

## tile=1
##------ wdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer0_7_215:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_268_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_229_7
nop
nop
nop
ELSE_LABEL1_268_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_229_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_7_215
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_10_7_216:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=33 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 29
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x840
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc600
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x840
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_addr odma_dm_burst_addr=0xc600
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_addr eodma_dm_burst_addr=0xc600
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_10_7_217:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_269_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_230_7
nop
nop
nop
ELSE_LABEL1_269_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_230_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_7_217
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_10_7_216
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0xd1
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0xd2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_20_7_218:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_270_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_231_7
nop
nop
nop
ELSE_LABEL1_270_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_231_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_7_218
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=3

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer_10_7_219:


## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=34 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7440
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x83c
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc5a0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x83c
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_addr odma_dm_burst_addr=0xc5a0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7680
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_addr eodma_dm_burst_addr=0xc5a0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_30_7_220:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_271_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_232_7
nop
nop
nop
ELSE_LABEL1_271_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_232_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_7_220
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer_40_7_221:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=34 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r11 r12 r11
 mov r12.lo 7469
 mov r12.hi 0
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xcbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xcbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x880
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xcc00
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xcbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xcbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x880
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xcc00
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x107ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xcc00
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x107ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xcc00
odma_dm_addr odma_dm_burst_addr=0xcc00
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r11 r12 r11
 mov r12.lo 7710
 mov r12.hi 0
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x107ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xcc00
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x107ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xcc00
eodma_dm_addr eodma_dm_burst_addr=0xcc00
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_c_outer_40_7_222:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_272_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_233_7
nop
nop
nop
ELSE_LABEL1_272_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_233_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_7_222
add.p0i r4 r4 1
st.p0i r4 r8 (20* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_40_7_221
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=34 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7649
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x83c
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc5a0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x83c
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1019f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_addr odma_dm_burst_addr=0xc5a0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7890
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1019f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc5a0
eodma_dm_addr eodma_dm_burst_addr=0xc5a0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_50_7_223:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_273_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_234_7
nop
nop
nop
ELSE_LABEL1_273_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_234_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_7_223
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer_10_7_219
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x7710
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x7800
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_60_7_224:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_274_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_235_7
nop
nop
nop
ELSE_LABEL1_274_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_235_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_7_224
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_70_7_225:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=33 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30509
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x840
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc600
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x840
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x101ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_addr odma_dm_burst_addr=0xc600
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30750
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x101ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xc600
eodma_dm_addr eodma_dm_burst_addr=0xc600
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_70_7_226:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_275_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_236_7
nop
nop
nop
ELSE_LABEL1_275_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_236_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_7_226
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_70_7_225
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x2910
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2910 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_6:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x77e1
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xfbcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=128 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x78d2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xfbcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xbfd0
eodma_dm_addr eodma_dm_burst_addr=0xbfd0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=8 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xc000
mov r3.hi 0x12
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=4 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=512 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_80_7_227:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_276_7
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_237_7
nop
nop
nop
ELSE_LABEL1_276_7:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_237_7:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_7_227
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7_top.asm" 2
# 37 "lib_bb_gp5.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_65793021889159015_3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x30
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x30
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
mov r7.lo 0xa000
mov r7.hi 0x8c
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
mov r6.lo (300*16)
mov r6.hi (0x10)
mov r7.lo 0x8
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0_batch_loop_end:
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
mov r7.lo 0xc8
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3 insts
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4 0x0
st r4 r8 (18* 4)
st r4 r8 (19* 4)
st r4 r8 (20* 4)
st r4 r8 (21* 4)
st r4 r8 (22* 4)
st r4 r8 (23* 4)
st r4 r8 (39* 4)

## c_tile
## tile=1
## ld_info filter arg=['p165'] ##
## ld_info com_w=[4] max_obuf=[4] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x1540
mov r2.hi 0x5
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
mov r2.lo 0
mov r2.hi 0
cmp.eq p0 r2 1
mov.p0 r6.lo 0x0
mov.p0 r6.hi 0x3000
xor.p0 r3 r3 r6
mov.p0 r2.lo 0x0
mov.p0 r2.hi 0x0
add.p0 r4 r2 r4
mov.p0 ibus r4 r3
ewdma_mask_len.p0 ewdma_mask_total_line=0 unused_mask_num=0
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_addr ewdma_dm_burst_addr=0x2940
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=864 cb=1 ewdma_total_line=1728 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p166', 'p167', 'p168', 'constant_prelu_slope_102', 'constant_prelu_rshift_11', 'no_zero_point', 'no_lut', 'no_bias', 'p169', 'p170', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[4, 2] in_dtype=['int8', 'int8'] depthwise=[0, 1] ele_offset=[0, 0] co=[48, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x4b90
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x293f ebdma_dm_start_addr=0x290f
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x293f ebdma_dm_start_addr=0x290f
ebdma_dm_addr ebdma_dm_burst_addr=0x290f
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=49 cb=1 ebdma_total_line=49 wo_bdma=0



## tile=1

## tile=1
##------ wdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_outer0_3_228:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_277_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_238_3
nop
nop
nop
ELSE_LABEL1_277_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_238_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer0_3_228
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

##------ bdma ------
bdma.wo.odma
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
nop.3
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer0_3_229:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_278_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_addr idma_dm_burst_addr=0xbfd0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_239_3
nop
nop
nop
ELSE_LABEL1_278_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
 ld r12 r8 (18* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 49104
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x73d0
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xbfd0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_239_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_279_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_240_3
nop
nop
nop
ELSE_LABEL1_279_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_240_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_3_229
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_10_3_230:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=33 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 29
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x840
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc600
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x840
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x179ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x179ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_addr odma_dm_burst_addr=0xc600
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_outer_10_3_231:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_280_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_241_3
nop
nop
nop
ELSE_LABEL1_280_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_241_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_10_3_231
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_10_3_232:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_281_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
idma_dm_addr idma_dm_burst_addr=0xc600
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_242_3
nop
nop
nop
ELSE_LABEL1_281_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
 ld r12 r8 (19* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 50688
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7a00
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xc600
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_242_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_282_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_243_3
nop
nop
nop
ELSE_LABEL1_282_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_243_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_3_232
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_10_3_230
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0xd1
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_outer_20_3_233:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_283_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_244_3
nop
nop
nop
ELSE_LABEL1_283_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_244_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_20_3_233
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0xd2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_20_3_234:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_284_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_addr idma_dm_burst_addr=0xbfd0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_245_3
nop
nop
nop
ELSE_LABEL1_284_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
 ld r12 r8 (18* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 49104
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x73d0
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xbfd0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_245_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_285_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_246_3
nop
nop
nop
ELSE_LABEL1_285_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_246_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_3_234
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=3

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer_10_3_235:


## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=34 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7440
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x83c
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc5a0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x83c
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1799f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1799f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_addr odma_dm_burst_addr=0xc5a0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_outer_30_3_236:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_286_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_247_3
nop
nop
nop
ELSE_LABEL1_286_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_247_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_30_3_236
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7680
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_30_3_237:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_287_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
idma_dm_addr idma_dm_burst_addr=0xc5a0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_248_3
nop
nop
nop
ELSE_LABEL1_287_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
 ld r12 r8 (19* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 50592
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x79a0
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xc5a0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_248_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_288_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_249_3
nop
nop
nop
ELSE_LABEL1_288_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_249_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_3_237
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer_40_3_238:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=34 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r11 r12 r11
 mov r12.lo 7469
 mov r12.hi 0
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xcbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xcbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x880
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xcc00
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xcbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xcbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x880
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xcc00
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17fff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xcc00
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17fff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xcc00
odma_dm_addr odma_dm_burst_addr=0xcc00
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_outer_40_3_239:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_289_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_250_3
nop
nop
nop
ELSE_LABEL1_289_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_250_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_40_3_239
add.p0i r4 r4 1
st.p0i r4 r8 (20* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r11 r12 r11
 mov r12.lo 7710
 mov r12.hi 0
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_c_outer_40_3_240:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_290_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x17fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xcc00
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x17fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xcc00
idma_dm_addr idma_dm_burst_addr=0xcc00
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_251_3
nop
nop
nop
ELSE_LABEL1_290_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x17fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xcc00
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x17fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xcc00
 ld r12 r8 (20* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 52224
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x8000
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xcc00
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_251_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_291_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_252_3
nop
nop
nop
ELSE_LABEL1_291_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_252_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_3_240
add.p0i r4 r4 1
st.p0i r4 r8 (20* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_40_3_238
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=34 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7649
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc59f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=34 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=34 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x83c
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc5a0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=34 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc59f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=34 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x83c
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1799f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1799f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc5a0
odma_dm_addr odma_dm_burst_addr=0xc5a0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_outer_50_3_241:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_292_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_253_3
nop
nop
nop
ELSE_LABEL1_292_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_253_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_50_3_241
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 7680
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 7890
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_50_3_242:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_293_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
idma_dm_addr idma_dm_burst_addr=0xc5a0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_254_3
nop
nop
nop
ELSE_LABEL1_293_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1799f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc5a0
 ld r12 r8 (19* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 50592
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x79a0
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xc5a0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_254_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_294_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_255_3
nop
nop
nop
ELSE_LABEL1_294_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_255_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_3_242
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer_10_3_235
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x7710
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_outer_60_3_243:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_295_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_256_3
nop
nop
nop
ELSE_LABEL1_295_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_256_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_60_3_243
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x7800
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_60_3_244:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_296_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_addr idma_dm_burst_addr=0xbfd0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_257_3
nop
nop
nop
ELSE_LABEL1_296_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
 ld r12 r8 (18* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 49104
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x73d0
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xbfd0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_257_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_297_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_258_3
nop
nop
nop
ELSE_LABEL1_297_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_258_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_3_244
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_70_3_245:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=33 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30509
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xc5ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x840
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc600
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xc5ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x840
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xc600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x179ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x179ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc600
odma_dm_addr odma_dm_burst_addr=0xc600
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_outer_70_3_246:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_298_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_259_3
nop
nop
nop
ELSE_LABEL1_298_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_259_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_70_3_246
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
 ld r12 r8 (18* 4)
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30750
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_70_3_247:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_299_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
idma_dm_addr idma_dm_burst_addr=0xc600
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_260_3
nop
nop
nop
ELSE_LABEL1_299_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x179ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc600
 ld r12 r8 (19* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 50688
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7a00
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xc600
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_260_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_300_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_261_3
nop
nop
nop
ELSE_LABEL1_300_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_261_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_3_247
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_70_3_245
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=432 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=432 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2940
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2940 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=4 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293e bdma_dm_start_addr=0x290f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x290f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_7:0' ##
## ld_info ci_h=33 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r13 r13 r10
ld r3 r13 0
ld r5 r13 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x77e1
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbfcf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=33 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=24 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=33 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=24 dm_dist=0x7fe
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xbfd0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=1 dcon_p_height=34 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=33 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbfcf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=33 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x7fe
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0xbfd0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=3 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=128 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x173cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xbfd0
odma_dm_addr odma_dm_burst_addr=0xbfd0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_outer_80_3_248:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_301_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_262_3
nop
nop
nop
ELSE_LABEL1_301_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=1 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=4 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x000f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_262_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_80_3_248
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x293f bdma_dm_start_addr=0x293f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x293f cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=64 obuf_q_height=32 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1dff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=32 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xf00
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=64 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r5 r8 (4 * 4)
ld r2 r8 (3 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 0
mov r11.hi 0x0
mul r10 r10 r11
add r5 r5 r10
ld r3 r5 0
ld r5 r5 4
mov r10.hi 0x3000
mov r10.lo 0x0
or r2 r2 r10
mov r10.hi 0x0
mov r10.lo 0x2000
or r4 r2 r10
mov r0.lo 0x78d2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x1dff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=10 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=10 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x7000
mov r3.hi 0x17
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=32 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=32 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xf00
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xf00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1e00
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_80_3_249:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_302_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=32 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=32 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_addr idma_dm_burst_addr=0xbfd0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_263_3
nop
nop
nop
ELSE_LABEL1_302_3:
##----------------idma-------------------
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x173cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xbfd0
 ld r12 r8 (18* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 49104
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x73d0
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0xbfd0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=32 dm_dist=0x5a0
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xf0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x78
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x78
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=64 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_263_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_303_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_264_3
nop
nop
nop
ELSE_LABEL1_303_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=32 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_264_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_3_249
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
## cu.wo.eodma
nop
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3_top.asm" 2
# 37 "lib_bb_gp5.asm" 2
