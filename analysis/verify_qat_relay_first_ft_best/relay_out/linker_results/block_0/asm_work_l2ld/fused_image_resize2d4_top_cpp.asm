# 1 "fused_image_resize2d4_top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_image_resize2d4_top.asm"
LIB_FUSED_IMAGE_RESIZE2D4_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_image_resize2d4_top.asm" 2
# 1 "fused_image_resize2d4.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_image_resize2d4.asm" 2
fused_image_resize2d4:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x46
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x46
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
mov r7.lo 0xe000
mov r7.hi 0xc4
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
fused_image_resize2d4_lg0_batch_loop_start:
bl fused_image_resize2d4_lg0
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
b.p1i fused_image_resize2d4_lg0_batch_loop_end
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
b.p1 fused_image_resize2d4_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_image_resize2d4_lg0_batch_loop_end:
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
mov r7.lo 0x120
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

# 1 "fused_image_resize2d4_lg0.asm" 1
fused_image_resize2d4_lg0:
## fused_image_resize2d4 insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##batch_idx 20
##in_tensor 24
##eidma_ext_addr_lo1 28
##segment_oh_offset 36
##segment_inh_offset 12
##segment_inh_size 40
##segment_h_start 40
##in_tensor1 32
##subfunction:resize_scale_adjust2_17817730575866793984_4
##subfunction:resize_bilinear_chw_iint8_oint8_17817730575866793984_4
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

##init scale param
mov r2 0
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1920 eidma_const_mode=1 eidma_const=0
eidma_ext_dist ext_dist=1920 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x780 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1920 loop_num=1 cont_data=0 index=0 type=0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

eidma.ub.cu
cu.wo.eidma

vmov v14.e0 0xf0; mov r0.lo 0x0
vmov v14.e1 0x26; mov r0.hi 0x0
vmov v14.e2 0x0; mov r1.lo 0x3c0
vmov v14.e3 0x1444; mov r1.hi 0x0
vmov v15.e0 0xa0; mov r2.lo 0x1e0
vmov v15.e1 0x19; mov r2.hi 0x0
vmov v15.e2 0x0; mov r3.lo 0x5a0
vmov v15.e3 0x1400; mov r3.hi 0x0
vmov v14.e4 0xffff
vmov v14.e5 0x4a23
vmov v15.e4 0xffff
vmov v15.e5 0x4a00
bl resize_scale_adjust2_17817730575866793984_4
nop
nop
nop

## HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2

ld r0 r8 4
ld r3 r8 8
mov r2 0
mov r6 0
st r6 r8 16
st r2 r8 12

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x780 eidma_dm_end_addr_lo=0xeef eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=876
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=876 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xb80 eidma_dm_end_addr_lo=0xeef eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=876 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x36c
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
resize_segment_17817730575866793984_4:
cmp.gt p0 r12 1
nop.2
eidma.wo.cu.p0

and r10 r12 1
cmp.eq p1 r10 0
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x780 eidma_dm_end_addr_lo=0xeef eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xef0 eidma_dm_end_addr_lo=0x165f eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=876
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=876 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xb80 eidma_dm_end_addr_lo=0xeef eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x12f0 eidma_dm_end_addr_lo=0x165f eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=876 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x36c
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=512
eodma_ext_dist ext_dist=512 loop_num=150 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
##eodma_ext_addr
mov ibus r6 r3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1660 eodma_dm_end_addr_lo=0x1425f eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x14260 eodma_dm_end_addr_lo=0x26e5f eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=512 loop_num=150 cont_data=0 index=0 type=0; mov r10.lo 0x2c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x1
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu

cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0xef0
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x780
mov.p1i r0.hi 0x0
mov.p1 r3.lo 0x4260
mov.p1 r3.hi 0x1
mov.p1i r3.lo 0x1660
mov.p1i r3.hi 0x0

mov r4 25
mov r5 38
mov r7 160
mov r8 240
mov r6 2
mov r2 240
mov r1 0x0
bl resize_bilinear_chw_iint8_oint8_17817730575866793984_4
nop
nop
nop

cu.ub.eidma
cu.ub.eodma

## HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2
ld r12 r8 0
ld r3 r8 8
ld r6 r8 16
ld r0 r8 4
ld r2 r8 12
mov r10.lo 0x6
mov r10.hi 0x0
cmp.lt p0 r12 r10
nop.2
b.p0 resize_segment_17817730575866793984_4
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xef0 eidma_dm_end_addr_lo=0x165f eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=876
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=876 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x12f0 eidma_dm_end_addr_lo=0x165f eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=876 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x36c
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=512
eodma_ext_dist ext_dist=512 loop_num=150 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
##eodma_ext_addr
mov ibus r6 r3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1660 eodma_dm_end_addr_lo=0x1425f eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=512 loop_num=150 cont_data=0 index=0 type=0; mov r10.lo 0x2c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x1
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x780
mov r0.hi 0x0
mov r3.lo 0x1660
mov r3.hi 0x0
mov r4 25
mov r5 38
mov r7 160
mov r8 240
mov r6 2
mov r2 240
mov r1 0x0
bl resize_bilinear_chw_iint8_oint8_17817730575866793984_4
nop
nop
nop

cu.ub.eodma

##HEAP_VM_BASE
mov r8.lo 0xfc00
mov r8.hi 0x2
ld r3 r8 8
ld r6 r8 16
ld r2 r8 12
nop

eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=512
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=512 loop_num=150 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x14260 eodma_dm_end_addr_lo=0x26e5f eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=512 loop_num=150 cont_data=0 index=0 type=0; mov r10.lo 0x2c00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x1
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0xef0
mov r0.hi 0x0
mov r3.lo 0x4260
mov r3.hi 0x1
mov r4 25
mov r5 38
mov r7 160
mov r8 240
mov r6 2
mov r2 240
mov r1 0x0
bl resize_bilinear_chw_iint8_oint8_17817730575866793984_4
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

##output addr r0(sx,int16),r1(wx,float16),r2(sy,int16),r3(wy,float16)
##dst_w,src_w,scale_xi,scale_xf,x_offset_i,x_offset_f in v14
##dst_h,src_h,scale_yi,scale_yf,y_offset_i,y_offset_f in v15
resize_scale_adjust2_17817730575866793984_4:
vseq v16 seq
vmov v20 16
vmov v21 0
vmov v22 0x4000
vmov v23 0x1
vmov v24 1
vmov v25 8
set eptr0 0 0 1 0
set eptr4 4 4 1 4
set eptr5 5 5 1 5

##x
vmov r4 v14.eptr0
vmov v18 v16
vadd v19 v16 v25
set eptr3 3 3 1 3; mov r9 8
vmov v5 r4
set eptr1 1 1 1 1; sub r4 r4 r9
vmov v6 r4
set eptr2 2 2 1 2; sub r4 r4 r9
vcmp.lt vpp0 v16 v5; mov a0 r0
vcmp.lt vpp1 v16 v6; mov a1 r1

resize_scale_adjust2_17817730575866793984_x_4:
vmadd vacc0 v14.eptr4 v14.eptr2 v18
vmadd vacc1 v14.eptr4 v14.eptr2 v19
vlsl vacc0 vacc0 15
vlsl vacc1 vacc1 15
vmadd vacc0 vacc0 v14.eptr3 v18
vmadd vacc1 vacc1 v14.eptr3 v19
vadd vacc0 vacc0 v14.eptr5
vadd vacc1 vacc1 v14.eptr5
vadd vacc0 vacc0 v23
vadd vacc1 vacc1 v23
vmov v11 vacc0.h14l0
vmov v13 vacc1.h14l0
vmov v10 vacc0.h30l15
vmov v12 vacc1.h30l15
vsub v8 v14.eptr1 v24
vadd v18 v18 v20
vadd v19 v19 v20
vlsr v11 v11 1
vlsr v13 v13 1
vcmp.lt vpp2 v10 v21
vcmp.lt vpp3 v12 v21
vmax v10 v10 v21
vmax v12 v12 v21
vcmp.ge vpp2 v10 v8
vcmp.ge vpp3 v12 v8
vsub.vpp2i v11 v22 v11
vsub.vpp3i v13 v22 v13
vmov.vpp2 v11 0x4000
vmov.vpp3 v13 0x4000
vmin v10 v10 v8
vmin v12 v12 v8
cmp.gt p0 r4 0
vmov.vpp2 v11 0x4000
vmov.vpp3 v13 0x4000
vmov v5 r4
sub.p0 r4 r4 r9
vstip.int16.vpp0 v10 a0 16 15; vmov.p0 v6 r4; b.p0 resize_scale_adjust2_17817730575866793984_x_4
vstip.int16.vpp1 v12 a0 16 15; sub.p0 r4 r4 r9
vstip.int16.vpp0 v11 a1 16 15; vcmp.lt.p0 vpp0 v16 v5
vstip.int16.vpp1 v13 a1 16 15; vcmp.lt.p0 vpp1 v16 v6

##y
vmov r4 v15.eptr0
vmov v18 v16
vadd v19 v16 v25
mov r9 8
vmov v5 r4
sub r4 r4 r9
vmov v6 r4
sub r4 r4 r9
vcmp.lt vpp0 v16 v5; mov a0 r2
vcmp.lt vpp1 v16 v6; mov a1 r3

resize_scale_adjust2_17817730575866793984_y_4:
vmadd vacc0 v15.eptr4 v15.eptr2 v18
vmadd vacc1 v15.eptr4 v15.eptr2 v19
vlsl vacc0 vacc0 15
vlsl vacc1 vacc1 15
vmadd vacc0 vacc0 v15.eptr3 v18
vmadd vacc1 vacc1 v15.eptr3 v19
vadd vacc0 vacc0 v15.eptr5
vadd vacc1 vacc1 v15.eptr5
vadd vacc0 vacc0 v23
vadd vacc1 vacc1 v23
vmov v11 vacc0.h14l0
vmov v13 vacc1.h14l0
vmov v10 vacc0.h30l15
vmov v12 vacc1.h30l15
vsub v8 v15.eptr1 v24
vadd v18 v18 v20
vadd v19 v19 v20
vlsr v11 v11 1
vlsr v13 v13 1
vcmp.lt vpp2 v10 v21
vcmp.lt vpp3 v12 v21
vmax v10 v10 v21
vmax v12 v12 v21
vcmp.ge vpp2 v10 v8
vcmp.ge vpp3 v12 v8
vsub.vpp2i v11 v22 v11
vsub.vpp3i v13 v22 v13
vmov.vpp2 v11 0x4000
vmov.vpp3 v13 0x4000
vmin v10 v10 v8
vmin v12 v12 v8
cmp.gt p0 r4 0
vmov.vpp2 v11 0x4000
vmov.vpp3 v13 0x4000
vmov v5 r4
sub.p0 r4 r4 r9
vstip.int16.vpp0 v10 a0 16 15; vmov.p0 v6 r4; b.p0 resize_scale_adjust2_17817730575866793984_y_4
vstip.int16.vpp1 v12 a0 16 15; sub.p0 r4 r4 r9
vstip.int16.vpp0 v11 a1 16 15; vcmp.lt.p0 vpp0 v16 v5
vstip.int16.vpp1 v13 a1 16 15; vcmp.lt.p0 vpp1 v16 v6

return
nop
nop
nop

##input addr r0, r1(sx,sy,wx,wy), output addr in r3, x_len in r2
##ih in r4, iw in r5, oc in r6, oh in r7, ow in r8
resize_bilinear_chw_iint8_oint8_17817730575866793984_4:
vseq v16 seq; mul r11 r2 6
set eptr0 0 0 1 0; add r10 r1 r11
set eptr1 1 1 1 1; mov a0 r10
set eptr2 2 2 1 2; mul r11 r2 2
vmov v31.e1 0x2000; add r10 r1 r11
vmov v31.e0 1; mov a6 r10
vmov v31.e2 0x4000; sub r10 r5 1
vmov v30 r10
sub r15 r7 1

##h
resize_bilinear_chw_iint8_oint8_17817730575866793984_height_4:
vldip0.int16 v10 a0 2 1; vldip1.int16 v19 a6 2 1; mov a1 r1
mul r12 r2 4
add r12 r1 r12
mov a2 r12
vldip0.int16 v26 a1 16 15; vldip1.int16 v8 a2 16 15; mul r13 r5 1
vldip0.int16 v27 a1 16 15; vldip1.int16 v9 a2 16 15; vmov v17 r8; mov r9 8
sub r10 r8 r9
vmov v18 r10
vcmp.lt vpp0 v16 v17; sub r10 r10 r9
vmov r11 v19.eptr0; sub r12 r4 1
vcmp.lt vpp1 v16 v18
nop.2
cmp.ge p3 r11 r12
mul r11 r11 r13
vmov.vpp0i v26 0; add r12 r0 r11
vmov.vpp1i v27 0; add r11 r3 0

resize_bilinear_chw_iint8_oint8_17817730575866793984_width_4:
vadd vacc0 v26 v31.eptr0; mov a5 r11
vadd vacc1 v27 v31.eptr0; mov a3 r12
vasl v11 v26 0; mul r13 r5 1
vasl v12 v27 0; sub r14 r6 2
vmin vacc0 vacc0 v30; add.p3 r13 r12 0
vmin vacc1 vacc1 v30; add.p3i r13 r12 r13
vasl v13 vacc0 0
vasl v14 vacc1 0
vldip0.int16 v26 a1 16 15; vldip1.int16 v8 a2 16 15; vmov v28 v8; mov a4 r13
vldip0.int16 v27 a1 16 15; vldip1.int16 v9 a2 16 15; vmov v29 v9; cmp.ge p0 r14 0

vld0.int8.vpp0 v0.i0 a3 0 0 v11.i0.3; vld1.int8.vpp0 v0.i2 a3 0 0 v11.i2.3
vld0.int8.vpp0 v2.i0 a4 0 0 v11.i0.3; vld1.int8.vpp0 v2.i2 a4 0 0 v11.i2.3; mul r13 r4 r5
vld0.int8.vpp1 v4.i0 a3 0 0 v12.i0.3; vld1.int8.vpp1 v4.i2 a3 0 0 v12.i2.3; mul r13 r13 1
vld0.int8.vpp1 v6.i0 a4 0 0 v12.i0.3; vld1.int8.vpp1 v6.i2 a4 0 0 v12.i2.3; add r12 r12 r13
vld0.int8.vpp0 v1.i0 a3 0 0 v13.i0.3; vld1.int8.vpp0 v1.i2 a3 0 0 v13.i2.3; mul r13 r5 1
vld0.int8.vpp0 v3.i0 a4 0 0 v13.i0.3; vld1.int8.vpp0 v3.i2 a4 0 0 v13.i2.3; b.p0i resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_last_4
vld0.int8.vpp1 v5.i0 a3 0 0 v14.i0.3; vld1.int8.vpp1 v5.i2 a3 0 0 v14.i2.3; add.p3 r13 r12 0
vld0.int8.vpp1 v7.i0 a4 0 0 v14.i0.3; vld1.int8.vpp1 v7.i2 a4 0 0 v14.i2.3; add.p3i r13 r12 r13
mov a3 r12

resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_4:
vmul vacc0 v0 v28; cmp.gt p0 r14 0
vmul vacc1 v2 v28; mov a4 r13
vmul vacc2 v4 v29; mul r13 r7 r8
vmul vacc3 v6 v29; mul r13 r13 1
vmadd vacc0 vacc0 v31.eptr2 v1; add r11 r11 r13
vmadd vacc1 vacc1 v31.eptr2 v3
vmadd vacc2 vacc2 v31.eptr2 v5
vmadd vacc3 vacc3 v31.eptr2 v7
vmsub vacc0 vacc0 v1 v28
vmsub vacc1 vacc1 v3 v28
vmsub vacc2 vacc2 v5 v29
vmsub vacc3 vacc3 v7 v29
vld0.int8.vpp0 v0.i0 a3 0 0 v11.i0.3; vld1.int8.vpp0 v0.i2 a3 0 0 v11.i2.3; vadd vacc0 vacc0 v31.eptr1
vld0.int8.vpp0 v2.i0 a4 0 0 v11.i0.3; vld1.int8.vpp0 v2.i2 a4 0 0 v11.i2.3; vadd vacc1 vacc1 v31.eptr1; mul r13 r4 r5
vld0.int8.vpp1 v4.i0 a3 0 0 v12.i0.3; vld1.int8.vpp1 v4.i2 a3 0 0 v12.i2.3; vadd vacc2 vacc2 v31.eptr1; mul r13 r13 1
vld0.int8.vpp1 v6.i0 a4 0 0 v12.i0.3; vld1.int8.vpp1 v6.i2 a4 0 0 v12.i2.3; vadd vacc3 vacc3 v31.eptr1; add r12 r12 r13
vld0.int8.vpp0 v1.i0 a3 0 0 v13.i0.3; vld1.int8.vpp0 v1.i2 a3 0 0 v13.i2.3; vasr v20 vacc0 14; mul r13 r5 1
vld0.int8.vpp0 v3.i0 a4 0 0 v13.i0.3; vld1.int8.vpp0 v3.i2 a4 0 0 v13.i2.3; vasr v21 vacc1 14; add.p3 r13 r12 0
vld0.int8.vpp1 v5.i0 a3 0 0 v14.i0.3; vld1.int8.vpp1 v5.i2 a3 0 0 v14.i2.3; vasr v24 vacc2 14; add.p3i r13 r12 r13
vld0.int8.vpp1 v7.i0 a4 0 0 v14.i0.3; vld1.int8.vpp1 v7.i2 a4 0 0 v14.i2.3; vasr v25 vacc3 14
nop.3
vmadd vacc1 vacc1 v10.eptr0 v20
nop
vmadd vacc3 vacc3 v10.eptr0 v24
vmsub vacc1 vacc1 v10.eptr0 v21
vmsub vacc3 vacc3 v10.eptr0 v25
vasr v20 vacc1 14
vasr v24 vacc3 14
nop.3
b.p0 resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_4
sub.p0 r14 r14 1
vstip.int8.vpp0 v20 a5 8 7; mov a3 r12
vst.int8.vpp1 v24 a5 0 7; mov a5 r11

resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_last_4:
vmul vacc0 v0 v28; sub r14 r6 1
vmul vacc1 v2 v28; mul r13 r4 r5
vmul vacc2 v4 v29; mul r13 r13 r6
vmul vacc3 v6 v29; mul r13 r13 1
vmadd vacc0 vacc0 v31.eptr2 v1; sub r12 r12 r13
vmadd vacc1 vacc1 v31.eptr2 v3
vmadd vacc2 vacc2 v31.eptr2 v5
vmadd vacc3 vacc3 v31.eptr2 v7
vmsub vacc0 vacc0 v1 v28; mul r13 r7 r8
vmsub vacc1 vacc1 v3 v28; mul r13 r13 r14
vmsub vacc2 vacc2 v5 v29; mul r13 r13 1
vmsub vacc3 vacc3 v7 v29; sub r11 r11 r13
vadd vacc0 vacc0 v31.eptr1
vadd vacc1 vacc1 v31.eptr1
vadd vacc2 vacc2 v31.eptr1
vadd vacc3 vacc3 v31.eptr1
vasr v20 vacc0 14
vasr v21 vacc1 14
vasr v24 vacc2 14
vasr v25 vacc3 14; cmp.gt p0 r10 0
vmov v17 r10
vmov v22 vpp0; sub.p0 r10 r10 r9
vmov v18 r10
vmadd vacc1 vacc1 v10.eptr0 v20
vcmp.lt.p0 vpp0 v16 v17
vmadd vacc3 vacc3 v10.eptr0 v24
vmsub vacc1 vacc1 v10.eptr0 v21
vmsub vacc3 vacc3 v10.eptr0 v25
vasr v20 vacc1 14
vasr v24 vacc3 14
vcmp.lt.p0 vpp1 v16 v18
vmov v23 vpp1
vmov vpp2 v22
vmov vpp3 v23; b.p0 resize_bilinear_chw_iint8_oint8_17817730575866793984_width_4
sub.p0 r10 r10 r9
vstip.int8.vpp2 v20 a5 8 7; vmov.vpp0i v26 0; mov r13 16
vst.int8.vpp3 v24 a5 0 7; vmov.vpp1i v27 0; add.p0 r11 r11 r13

cmp.gt p0 r15 0
mul r10 r8 1
nop
b.p0 resize_bilinear_chw_iint8_oint8_17817730575866793984_height_4
sub.p0 r15 r15 1
add.p0 r3 r3 r10
nop

return
nop
nop
nop
# 168 "fused_image_resize2d4.asm" 2
# 4 "fused_image_resize2d4_top.asm" 2
