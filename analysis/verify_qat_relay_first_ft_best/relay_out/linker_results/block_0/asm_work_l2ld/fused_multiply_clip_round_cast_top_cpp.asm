# 1 "fused_multiply_clip_round_cast_top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_multiply_clip_round_cast_top.asm"
LIB_FUSED_MULTIPLY_CLIP_ROUND_CAST_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_clip_round_cast_top.asm" 2
# 1 "fused_multiply_clip_round_cast.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_clip_round_cast.asm" 2
fused_multiply_clip_round_cast:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x60
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x60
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
mov r7.lo 0x0
mov r7.hi 0x0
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
ld r4 r1 (((15) * 4 * 4) + 6 * 4)
ld r5 r1 (((15) * 4 * 4) + 7 * 4)
ld r3 r1 (2 * 4)
mov r7 0
st r7 r8 (29* 4)
mov r7.lo 0x0
mov r7.hi 0x0
add r4 r7 r4
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r6 r7
st r4 r11 0
st r5 r11 4
lsr r3 r3 7
and r3 r3 0x1
cmp.eq p0 r3 1
ld.p0 r4 r1 (((15) * 4 * 4) + 20 * 4)
ld.p0 r5 r1 (((15) * 4 * 4) + 21 * 4)
mov.p0 r7.lo 0x0
mov.p0 r7.hi 0x0
st.p0 r7 r8 (29* 4)
add.p0 r7 r4 r7
addc.p0 r5 r5 0
mov.p0 mbox0.s28 r5
ld.nmi.p0 r4 r7 0
add.p0 r7 r7 4
addc.p0 r5 r5 0
mov.p0 mbox0.s28 r5
ld.nmi.p0 r5 r7 0
mov.p0 r7.lo 0x0
mov.p0 r7.hi 0x0
add.p0 r11 r6 r7
st.p0 r4 r11 0
st.p0 r5 r11 4
ld r3 r1 (26* 4)
ld r15 r1 (27* 4)
ld r0 r1 (((15) * 4 * 4) + 13 * 4)
mov r8.lo (200*16)
mov r8.hi (0x10)
add r3 r3 4
addc r15 r15 0
st r9 r8 (1 * 4)
st r6 r8 (4 * 4)
fused_multiply_clip_round_cast_lg0_batch_loop_start:
bl fused_multiply_clip_round_cast_lg0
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
b.p1i fused_multiply_clip_round_cast_lg0_batch_loop_end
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
bl fused_multiply_clip_round_cast_lg0_batch_out_addr_incr
mov r7.lo 0x0
mov r7.hi 0x0
st r7 r8 (30* 4)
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
b.p1 fused_multiply_clip_round_cast_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_clip_round_cast_lg0_batch_loop_end:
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
mov r7.lo 0x188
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

fused_multiply_clip_round_cast_lg0_batch_out_addr_incr:
ld r0 r8 (15* 4)
ld r2 r1 (((15) * 4 * 4) + 13 * 4)
ld r11 r1 (((15) * 4 * 4) + 3 * 4)
ld r12 r1 (10* 4)
ld r7 r1 (7 * 4)
ld r4 r1 (8 * 4)
ld r10 r1 (9 * 4)
sub r2 r2 r0
mov r5 r2
fused_multiply_clip_round_cast_lg0_data_out_buf_id_loop1:
cmp.gt p0 r5 0
sub.p0 r5 r5 1
add.p0 r11 r11 r12
b.p0 fused_multiply_clip_round_cast_lg0_data_out_buf_id_loop1
nop
nop
nop
add r12 r11 r12
mov r5 r7
mov r0 r4
fused_multiply_clip_round_cast_lg0_data_out_addr_loop1:
cmp.gt p0 r11 0
sub.p0 r11 r11 1
add.p0 r7 r7 r10
addc.p0 r4 r4 0
b.p0 fused_multiply_clip_round_cast_lg0_data_out_addr_loop1
nop
nop
nop
fused_multiply_clip_round_cast_lg0_data_out_addr_nxt_loop1:
cmp.gt p0 r12 0
sub.p0 r12 r12 1
add.p0 r5 r5 r10
addc.p0 r0 r0 0
b.p0 fused_multiply_clip_round_cast_lg0_data_out_addr_nxt_loop1
nop
nop
nop
ld r10 r1 (2 * 4)
nop.4
lsr r10 r10 5
and r10 r10 0x1
cmp.eq p0 r10 1
ld.p0 r11 r8 (30* 4)
sub.p0i r10 r5 r7
subc.p0i r12 r0 r4
nop.2
add.p0 r7 r7 r11
addc.p0 r4 r4 0
add.p0 r5 r5 r11
addc.p0 r0 r0 0
mov.p0 mbox0.s28 r4
ld.nmi.p0 r11 r7 0
mov.p0 mbox0.s28 r0
ld.nmi.p0 r12 r5 0
add.p0 r7 r7 4
addc.p0 r4 r4 0
add.p0 r5 r5 4
addc.p0 r0 r0 0
sub.p0 r10 r12 r11
mov.p0 mbox0.s28 r4
ld.nmi.p0 r11 r7 0
mov.p0 mbox0.s28 r0
ld.nmi.p0 r12 r5 0
nop.4
subc.p0 r12 r12 r11
return
nop
nop
nop

# 1 "fused_multiply_clip_round_cast_lg0.asm" 1
fused_multiply_clip_round_cast_lg0:
## fused_multiply_clip_round_cast insts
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
##subfunction:_multiply_constant_0_iint8_if16_ouint8_17817730571745871872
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
eidma_ext_dist ext_dist=1024 loop_num=47 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xbc03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=47 cont_data=0 index=0 type=0; mov r10.lo 0xbc00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
_multiply_segment_17817730571745871872:
cmp.gt p0 r12 1
nop.2
eidma.wo.cu.p0

and r10 r12 1
cmp.eq p1 r10 0
##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=47 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xbc03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0xbc04 eidma_dm_end_addr_lo=0x17807 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=47 cont_data=0 index=0 type=0; mov r10.lo 0xbc00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=47 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x17808 eodma_dm_end_addr_lo=0x23407 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x23408 eodma_dm_end_addr_lo=0x2f007 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=47 cont_data=0 index=0 type=0; mov r10.lo 0xbc00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu

cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0xbc04
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x0
mov.p1i r0.hi 0x0
mov.p1 r2.lo 0x3408
mov.p1 r2.hi 0x2
mov.p1i r2.lo 0x7808
mov.p1i r2.hi 0x1
vmov v14.e0 0x405d
bl _multiply_constant_0_iint8_if16_ouint8_17817730571745871872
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
b.p0 _multiply_segment_17817730571745871872
add r12 r12 1
st r12 r8 0
nop

eidma.wo.cu

##------ eidma ------##
eidma_layer_cfg0 eidma_right_shift_amt=0 eidma_outer_data_format=2 eidma_inner_data_format=2 eidma_p_width=1024
##eidma_ext_addr
mov ibus r2 r0
eidma_ext_dist ext_dist=1024 loop_num=36 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0xbc03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=36 cont_data=0 index=0 type=0; mov r10.lo 0x9000
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=47 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x23408 eodma_dm_end_addr_lo=0x2f007 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=47 cont_data=0 index=0 type=0; mov r10.lo 0xbc00
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0xbc04
mov r0.hi 0x0
mov r2.lo 0x3408
mov r2.hi 0x2
vmov v14.e0 0x405d
bl _multiply_constant_0_iint8_if16_ouint8_17817730571745871872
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
eodma_ext_dist ext_dist=1024 loop_num=36 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x17808 eodma_dm_end_addr_lo=0x23407 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=36 cont_data=0 index=0 type=0; mov r10.lo 0x9000
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x0
mov r0.hi 0x0
mov r2.lo 0x7808
mov r2.hi 0x1
vmov v14.e0 0x405d
bl _multiply_constant_0_iint8_if16_ouint8_17817730571745871872_last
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

##input addr in r0, output addr in r2, constanst in v14.e0
_multiply_constant_0_iint8_if16_ouint8_17817730571745871872:
mov a0 r0
vldip0.int8 v0 a0 8 7; set eptr0 0 0 1 0; mov a2 r2
vldip0.int8 v1 a0 8 7
vldip0.int8 v2 a0 8 7
vldip0.int8 v3 a0 8 7
vldip0.int8 v4 a0 8 7; mov r6.lo 0x257
vldip0.int8 v5 a0 8 7; mov r6.hi 0x0
vldip0.int8 v6 a0 8 7
vldip0.int8 v7 a0 8 7
vldip0.int8 v8 a0 8 7
vldip0.int8 v9 a0 8 7
vfloat v0 v0 0
vfloat v1 v1 0
vfloat v2 v2 0
vfloat v3 v3 0
vfloat v4 v4 0
vfloat v5 v5 0
vfloat v6 v6 0
vfloat v7 v7 0
vfloat v8 v8 0
vfloat v9 v9 0

_multiply_constant_0_iint8_if16_ouint8_17817730571745871872_segment:
vldip0.int8 v0 a0 8 7; vmul.f16 v20 v14.eptr0 v0
vldip0.int8 v1 a0 8 7; vmul.f16 v21 v14.eptr0 v1
vldip0.int8 v2 a0 8 7; vmul.f16 v22 v14.eptr0 v2
vldip0.int8 v3 a0 8 7; vmul.f16 v23 v14.eptr0 v3
vldip0.int8 v4 a0 8 7; vmul.f16 v24 v14.eptr0 v4
vldip0.int8 v5 a0 8 7; vmul.f16 v25 v14.eptr0 v5
vldip0.int8 v6 a0 8 7; vmul.f16 v26 v14.eptr0 v6
vldip0.int8 v7 a0 8 7; vmul.f16 v27 v14.eptr0 v7
vldip0.int8 v8 a0 8 7; vmul.f16 v28 v14.eptr0 v8
vldip0.int8 v9 a0 8 7; vmul.f16 v29 v14.eptr0 v9
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vint.round v27 v27 0
vint.round v28 v28 0
vint.round v29 v29 0
vstip.uint8 v20 a2 8 7; vfloat v0 v0 0; cmp.gt p0 r6 0
vstip.uint8 v21 a2 8 7; vfloat v1 v1 0
vstip.uint8 v22 a2 8 7; vfloat v2 v2 0
vstip.uint8 v23 a2 8 7; vfloat v3 v3 0
vstip.uint8 v24 a2 8 7; vfloat v4 v4 0
vstip.uint8 v25 a2 8 7; vfloat v5 v5 0
vstip.uint8 v26 a2 8 7; vfloat v6 v6 0; b.p0 _multiply_constant_0_iint8_if16_ouint8_17817730571745871872_segment
vstip.uint8 v27 a2 8 7; vfloat v7 v7 0; sub r6 r6 1
vstip.uint8 v28 a2 8 7; vfloat v8 v8 0
vstip.uint8 v29 a2 8 7; vfloat v9 v9 0

vldip0.int8 v0 a0 8 7; vmul.f16 v20 v14.eptr0 v0
vldip0.int8 v1 a0 8 7; vmul.f16 v21 v14.eptr0 v1
vldip0.int8 v2 a0 8 7; vmul.f16 v22 v14.eptr0 v2
vldip0.int8 v3 a0 8 7; vmul.f16 v23 v14.eptr0 v3
vldip0.int8 v4 a0 8 7; vmul.f16 v24 v14.eptr0 v4
vldip0.int8 v5 a0 8 7; vmul.f16 v25 v14.eptr0 v5
vmul.f16 v26 v14.eptr0 v6
vmul.f16 v27 v14.eptr0 v7
vmul.f16 v28 v14.eptr0 v8
vmul.f16 v29 v14.eptr0 v9
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vint.round v27 v27 0
vint.round v28 v28 0
vint.round v29 v29 0
vstip.uint8 v20 a2 8 7; vfloat v0 v0 0
vstip.uint8 v21 a2 8 7; vfloat v1 v1 0
vstip.uint8 v22 a2 8 7; vfloat v2 v2 0
vstip.uint8 v23 a2 8 7; vfloat v3 v3 0
vstip.uint8 v24 a2 8 7; vfloat v4 v4 0
vstip.uint8 v25 a2 8 7; vfloat v5 v5 0
vstip.uint8 v26 a2 8 7
vstip.uint8 v27 a2 8 7
vstip.uint8 v28 a2 8 7
vstip.uint8 v29 a2 8 7

vmul.f16 v20 v14.eptr0 v0
vmul.f16 v21 v14.eptr0 v1
vmul.f16 v22 v14.eptr0 v2
vmul.f16 v23 v14.eptr0 v3
vmul.f16 v24 v14.eptr0 v4
vmul.f16 v25 v14.eptr0 v5
nop.4
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
nop.1
vstip.uint8 v20 a2 8 7
vstip.uint8 v21 a2 8 7
vstip.uint8 v22 a2 8 7
vstip.uint8 v23 a2 8 7
vstip.uint8 v24 a2 8 7
vstip.uint8 v25 a2 8 7

return
nop
nop
nop

##input addr in r0, output addr in r2, constanst in v14.e0
_multiply_constant_0_iint8_if16_ouint8_17817730571745871872_last:
mov a0 r0
vldip0.int8 v0 a0 8 7; set eptr0 0 0 1 0; mov a2 r2
vldip0.int8 v1 a0 8 7
vldip0.int8 v2 a0 8 7
vldip0.int8 v3 a0 8 7
vldip0.int8 v4 a0 8 7; mov r6.lo 0x1ca
vldip0.int8 v5 a0 8 7; mov r6.hi 0x0
vldip0.int8 v6 a0 8 7
vldip0.int8 v7 a0 8 7
vldip0.int8 v8 a0 8 7
vldip0.int8 v9 a0 8 7
vfloat v0 v0 0
vfloat v1 v1 0
vfloat v2 v2 0
vfloat v3 v3 0
vfloat v4 v4 0
vfloat v5 v5 0
vfloat v6 v6 0
vfloat v7 v7 0
vfloat v8 v8 0
vfloat v9 v9 0

_multiply_constant_0_iint8_if16_ouint8_17817730571745871872_last_segment:
vldip0.int8 v0 a0 8 7; vmul.f16 v20 v14.eptr0 v0
vldip0.int8 v1 a0 8 7; vmul.f16 v21 v14.eptr0 v1
vldip0.int8 v2 a0 8 7; vmul.f16 v22 v14.eptr0 v2
vldip0.int8 v3 a0 8 7; vmul.f16 v23 v14.eptr0 v3
vldip0.int8 v4 a0 8 7; vmul.f16 v24 v14.eptr0 v4
vldip0.int8 v5 a0 8 7; vmul.f16 v25 v14.eptr0 v5
vldip0.int8 v6 a0 8 7; vmul.f16 v26 v14.eptr0 v6
vldip0.int8 v7 a0 8 7; vmul.f16 v27 v14.eptr0 v7
vldip0.int8 v8 a0 8 7; vmul.f16 v28 v14.eptr0 v8
vldip0.int8 v9 a0 8 7; vmul.f16 v29 v14.eptr0 v9
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vint.round v27 v27 0
vint.round v28 v28 0
vint.round v29 v29 0
vstip.uint8 v20 a2 8 7; vfloat v0 v0 0; cmp.gt p0 r6 0
vstip.uint8 v21 a2 8 7; vfloat v1 v1 0
vstip.uint8 v22 a2 8 7; vfloat v2 v2 0
vstip.uint8 v23 a2 8 7; vfloat v3 v3 0
vstip.uint8 v24 a2 8 7; vfloat v4 v4 0
vstip.uint8 v25 a2 8 7; vfloat v5 v5 0
vstip.uint8 v26 a2 8 7; vfloat v6 v6 0; b.p0 _multiply_constant_0_iint8_if16_ouint8_17817730571745871872_last_segment
vstip.uint8 v27 a2 8 7; vfloat v7 v7 0; sub r6 r6 1
vstip.uint8 v28 a2 8 7; vfloat v8 v8 0
vstip.uint8 v29 a2 8 7; vfloat v9 v9 0

vldip0.int8 v0 a0 8 7; vmul.f16 v20 v14.eptr0 v0
vldip0.int8 v1 a0 8 7; vmul.f16 v21 v14.eptr0 v1
vldip0.int8 v2 a0 8 7; vmul.f16 v22 v14.eptr0 v2
vldip0.int8 v3 a0 8 7; vmul.f16 v23 v14.eptr0 v3
vldip0.int8 v4 a0 8 7; vmul.f16 v24 v14.eptr0 v4
vldip0.int8 v5 a0 8 7; vmul.f16 v25 v14.eptr0 v5
vldip0.int8 v6 a0 8 7; vmul.f16 v26 v14.eptr0 v6
vldip0.int8 v7 a0 8 7; vmul.f16 v27 v14.eptr0 v7
vmul.f16 v28 v14.eptr0 v8
vmul.f16 v29 v14.eptr0 v9
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vint.round v27 v27 0
vint.round v28 v28 0
vint.round v29 v29 0
vstip.uint8 v20 a2 8 7; vfloat v0 v0 0
vstip.uint8 v21 a2 8 7; vfloat v1 v1 0
vstip.uint8 v22 a2 8 7; vfloat v2 v2 0
vstip.uint8 v23 a2 8 7; vfloat v3 v3 0
vstip.uint8 v24 a2 8 7; vfloat v4 v4 0
vstip.uint8 v25 a2 8 7; vfloat v5 v5 0
vstip.uint8 v26 a2 8 7; vfloat v6 v6 0
vstip.uint8 v27 a2 8 7; vfloat v7 v7 0
vstip.uint8 v28 a2 8 7
vstip.uint8 v29 a2 8 7

vmul.f16 v20 v14.eptr0 v0
vmul.f16 v21 v14.eptr0 v1
vmul.f16 v22 v14.eptr0 v2
vmul.f16 v23 v14.eptr0 v3
vmul.f16 v24 v14.eptr0 v4
vmul.f16 v25 v14.eptr0 v5
vmul.f16 v26 v14.eptr0 v6
vmul.f16 v27 v14.eptr0 v7
nop.2
nop.3
vint.round v20 v20 0
vint.round v21 v21 0
vint.round v22 v22 0
vint.round v23 v23 0
vint.round v24 v24 0
vint.round v25 v25 0
vint.round v26 v26 0
vstip.uint8 v20 a2 8 7; vint.round v27 v27 0
vstip.uint8 v21 a2 8 7
vstip.uint8 v22 a2 8 7
vstip.uint8 v23 a2 8 7
vstip.uint8 v24 a2 8 7
vstip.uint8 v25 a2 8 7
vstip.uint8 v26 a2 8 7
vstip.uint8 v27 a2 8 7

return
nop
nop
nop
# 261 "fused_multiply_clip_round_cast.asm" 2
# 4 "fused_multiply_clip_round_cast_top.asm" 2
