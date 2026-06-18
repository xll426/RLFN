# 1 "fused_transpose_top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_transpose_top.asm"
LIB_FUSED_TRANSPOSE_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_transpose_top.asm" 2
# 1 "fused_transpose.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_transpose.asm" 2
fused_transpose:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x5f
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x5f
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
mov r7.lo 0x0
mov r7.hi 0x0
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
fused_transpose_lg0_batch_loop_start:
bl fused_transpose_lg0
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
b.p1i fused_transpose_lg0_batch_loop_end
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
b.p1 fused_transpose_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_transpose_lg0_batch_loop_end:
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
mov r7.lo 0x184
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

# 1 "fused_transpose_lg0.asm" 1
fused_transpose_lg0:
## fused_transpose insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##batch_idx 20
##subfunction:transpose_h_iint8_oint8_17817730546364506112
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
eidma_ext_dist ext_dist=1024 loop_num=46 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xbb83 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=46 cont_data=0 index=0 type=0; mov r10.lo 0xb800
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=896
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=896 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xb800 eidma_dm_end_addr_lo=0xbb83 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=896 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x380
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
transpose_segment_17817730546364506112:
cmp.gt p0 r12 1
and r10 r12 1
cmp.eq p1 r10 0
eidma.wo.cu.p0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=46 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xbb83 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xbb84 eidma_dm_end_addr_lo=0x17707 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=46 cont_data=0 index=0 type=0; mov r10.lo 0xb800
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=896
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=896 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xb800 eidma_dm_end_addr_lo=0xbb83 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x17384 eidma_dm_end_addr_lo=0x17707 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=896 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x380
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=896
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=896 loop_num=1 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x23288 eodma_dm_end_addr_lo=0x2ee07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x17708 eodma_dm_end_addr_lo=0x23287 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=896 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x380
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=46 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x23608 eodma_dm_end_addr_lo=0x2ee07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x17a88 eodma_dm_end_addr_lo=0x23287 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=46 cont_data=0 index=0 type=0; mov r10.lo 0xb800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu
cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0xbb84
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x0
mov.p1i r0.hi 0x0
mov.p1 r1.lo 0x3288
mov.p1 r1.hi 0x2
mov.p1i r1.lo 0x7708
mov.p1i r1.hi 0x1
mov r4.lo 0x32
mov r4.hi 0x0
mov r5.lo 0x4
mov r5.hi 0x0
mov r6.lo 0xf0
mov r6.hi 0x0
bl transpose_h_iint8_oint8_17817730546364506112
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

mov r10.lo 0xb
mov r10.hi 0x0
cmp.lt p0 r12 r10
nop.2
b.p0 transpose_segment_17817730546364506112
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=37 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xbb83 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=37 cont_data=0 index=0 type=0; mov r10.lo 0x9400
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=512
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=512 loop_num=1 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x9400 eidma_dm_end_addr_lo=0xbb83 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=512 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x200
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=896
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=896 loop_num=1 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x23288 eodma_dm_end_addr_lo=0x2ee07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=896 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x380
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=46 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x23608 eodma_dm_end_addr_lo=0x2ee07 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=46 cont_data=0 index=0 type=0; mov r10.lo 0xb800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0xbb84
mov r0.hi 0x0
mov r1.lo 0x3288
mov r1.hi 0x2
mov r4.lo 0x32
mov r4.hi 0x0
mov r5.lo 0x4
mov r5.hi 0x0
mov r6.lo 0xf0
mov r6.hi 0x0
bl transpose_h_iint8_oint8_17817730546364506112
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

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=512
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=512 loop_num=1 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x17708 eodma_dm_end_addr_lo=0x23287 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=512 loop_num=1 cont_data=0 index=0 type=0; mov r10.lo 0x200
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=37 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x17908 eodma_dm_end_addr_lo=0x23287 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=37 cont_data=0 index=0 type=0; mov r10.lo 0x9400
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x0
mov r0.hi 0x0
mov r1.lo 0x7708
mov r1.hi 0x1
mov r4.lo 0x28
mov r4.hi 0x0
mov r5.lo 0x4
mov r5.hi 0x0
mov r6.lo 0xf0
mov r6.hi 0x0
bl transpose_h_iint8_oint8_17817730546364506112_last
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

##h<=w##input r0 output r1
##[channel,height,width] in [r4,r5,r6]
transpose_h_iint8_oint8_17817730546364506112:
vseq v16 seq; sub r4 r4 1
vmov v17 0x4; mov r7 8
mul r12 r6 1
vmul vacc2 v16 v17; mul r13 r5 r7
mov r9.lo 0x3c0
vmov v18 vacc2.h15l0; mov r9.hi 0x0
lsl r13 r13 0

transpose_h_iint8_oint8_17817730546364506112_channel:
add r2 r0 0
add r3 r1 0
mov a0 r2
sub r11 r5 1

transpose_h_iint8_oint8_17817730546364506112_height:
vldip0.int8 v0 a0 8 7; mov a1 r3
vldip0.int8 v1 a0 8 7; add r8 r3 r13
vldip0.int8 v2 a0 8 7; mov r7.lo 0x0
vldip0.int8 v3 a0 8 7; mov r7.hi 0x0
vldip0.int8 v4 a0 8 7
vldip0.int8 v5 a0 8 7
vldip0.int8 v6 a0 8 7
vldip0.int8 v7 a0 8 7
vldip0.int8 v8 a0 8 7
vldip0.int8 v9 a0 8 7

transpose_h_iint8_oint8_17817730546364506112_w_loop:
vldip0.int8 v0 a0 8 7; vst.int8 v0.i0 a1 0 0 v18.i0.3; mov a2 r8
cmp.gt p0 r7 0
vst.int8 v0.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v1 a0 8 7; vst.int8 v1.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v1.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v2 a0 8 7; vst.int8 v2.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v2.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v3 a0 8 7; vst.int8 v3.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v3.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v4 a0 8 7; vst.int8 v4.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v4.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v5 a0 8 7; vst.int8 v5.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v5.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v6 a0 8 7; vst.int8 v6.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v6.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v7 a0 8 7; vst.int8 v7.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v7.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v8 a0 8 7; vst.int8 v8.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v8.i2 a1 0 0 v18.i2.3; add r8 r8 r13
b.p0 transpose_h_iint8_oint8_17817730546364506112_w_loop
vldip0.int8 v9 a0 8 7; vst.int8 v9.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v9.i2 a2 0 0 v18.i2.3; add r8 r8 r13
sub.p0 r7 r7 1

###################################
vldip0.int8 v0 a0 8 7; vst.int8 v0.i0 a1 0 0 v18.i0.3; mov a2 r8
cmp.gt p0 r11 0
vst.int8 v0.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v1 a0 8 7; vst.int8 v1.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v1.i2 a2 0 0 v18.i2.3; add r8 r8 r13
sub.p0 r11 r11 1
vldip0.int8 v2 a0 8 7; vst.int8 v2.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v2.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v3 a0 8 7; vst.int8 v3.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v3.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v4 a0 8 7; vst.int8 v4.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v4.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v5 a0 8 7; vst.int8 v5.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v5.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v6 a0 8 7; vst.int8 v6.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v6.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v7 a0 8 7; vst.int8 v7.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v7.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v8 a0 8 7; vst.int8 v8.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v8.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v9 a0 8 7; vst.int8 v9.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v9.i2 a2 0 0 v18.i2.3; add r8 r8 r13

##last vv num
vst.int8 v0.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v0.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v1.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v1.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v2.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v2.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v3.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v3.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v4.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v4.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v5.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v5.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v6.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v6.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v7.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v7.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v8.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v8.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v9.i0 a2 0 0 v18.i0.3; b.p0 transpose_h_iint8_oint8_17817730546364506112_height
vst.int8 v9.i2 a2 0 0 v18.i2.3; add.p0 r2 r2 r12


add.p0 r3 r3 1
mov.p0 a0 r2

cmp.gt p0 r4 0
mul r10 r9 1
mul r11 r9 1
b.p0 transpose_h_iint8_oint8_17817730546364506112_channel
sub.p0 r4 r4 1
add.p0 r0 r0 r10
add.p0 r1 r1 r11

return
nop
nop
nop

##h<=w##input r0 output r1
##[channel,height,width] in [r4,r5,r6]
transpose_h_iint8_oint8_17817730546364506112_last:
vseq v16 seq; sub r4 r4 1
vmov v17 0x4; mov r7 8
mul r12 r6 1
vmul vacc2 v16 v17; mul r13 r5 r7
mov r9.lo 0x3c0
vmov v18 vacc2.h15l0; mov r9.hi 0x0
lsl r13 r13 0

transpose_h_iint8_oint8_17817730546364506112_last_channel:
add r2 r0 0
add r3 r1 0
mov a0 r2
sub r11 r5 1

transpose_h_iint8_oint8_17817730546364506112_last_height:
vldip0.int8 v0 a0 8 7; mov a1 r3
vldip0.int8 v1 a0 8 7; add r8 r3 r13
vldip0.int8 v2 a0 8 7; mov r7.lo 0x0
vldip0.int8 v3 a0 8 7; mov r7.hi 0x0
vldip0.int8 v4 a0 8 7
vldip0.int8 v5 a0 8 7
vldip0.int8 v6 a0 8 7
vldip0.int8 v7 a0 8 7
vldip0.int8 v8 a0 8 7
vldip0.int8 v9 a0 8 7

transpose_h_iint8_oint8_17817730546364506112_last_w_loop:
vldip0.int8 v0 a0 8 7; vst.int8 v0.i0 a1 0 0 v18.i0.3; mov a2 r8
cmp.gt p0 r7 0
vst.int8 v0.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v1 a0 8 7; vst.int8 v1.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v1.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v2 a0 8 7; vst.int8 v2.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v2.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v3 a0 8 7; vst.int8 v3.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v3.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v4 a0 8 7; vst.int8 v4.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v4.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v5 a0 8 7; vst.int8 v5.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v5.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v6 a0 8 7; vst.int8 v6.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v6.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v7 a0 8 7; vst.int8 v7.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v7.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v8 a0 8 7; vst.int8 v8.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v8.i2 a1 0 0 v18.i2.3; add r8 r8 r13
b.p0 transpose_h_iint8_oint8_17817730546364506112_last_w_loop
vldip0.int8 v9 a0 8 7; vst.int8 v9.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v9.i2 a2 0 0 v18.i2.3; add r8 r8 r13
sub.p0 r7 r7 1

###################################
vldip0.int8 v0 a0 8 7; vst.int8 v0.i0 a1 0 0 v18.i0.3; mov a2 r8
cmp.gt p0 r11 0
vst.int8 v0.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v1 a0 8 7; vst.int8 v1.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v1.i2 a2 0 0 v18.i2.3; add r8 r8 r13
sub.p0 r11 r11 1
vldip0.int8 v2 a0 8 7; vst.int8 v2.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v2.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v3 a0 8 7; vst.int8 v3.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v3.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v4 a0 8 7; vst.int8 v4.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v4.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v5 a0 8 7; vst.int8 v5.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v5.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v6 a0 8 7; vst.int8 v6.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v6.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v7 a0 8 7; vst.int8 v7.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v7.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v8 a0 8 7; vst.int8 v8.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v8.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vldip0.int8 v9 a0 8 7; vst.int8 v9.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v9.i2 a2 0 0 v18.i2.3; add r8 r8 r13

##last vv num
vst.int8 v0.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v0.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v1.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v1.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v2.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v2.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v3.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v3.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v4.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v4.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v5.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v5.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v6.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v6.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v7.i0 a2 0 0 v18.i0.3; mov a1 r8
vst.int8 v7.i2 a2 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v8.i0 a1 0 0 v18.i0.3; mov a2 r8
vst.int8 v8.i2 a1 0 0 v18.i2.3; add r8 r8 r13
vst.int8 v9.i0 a2 0 0 v18.i0.3; b.p0 transpose_h_iint8_oint8_17817730546364506112_last_height
vst.int8 v9.i2 a2 0 0 v18.i2.3; add.p0 r2 r2 r12


add.p0 r3 r3 1
mov.p0 a0 r2

cmp.gt p0 r4 0
mul r10 r9 1
mul r11 r9 1
b.p0 transpose_h_iint8_oint8_17817730546364506112_last_channel
sub.p0 r4 r4 1
add.p0 r0 r0 r10
add.p0 r1 r1 r11

return
nop
nop
nop
# 168 "fused_transpose.asm" 2
# 4 "fused_transpose_top.asm" 2
