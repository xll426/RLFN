# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__top.asm"
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_6449230231440309272__TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_.asm" 2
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
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x0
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
ld r4 r1 (((15) * 4 * 4) + 4 * 4)
ld r5 r1 (((15) * 4 * 4) + 5 * 4)
ld r3 r1 (2 * 4)
mov r7 0
st r7 r8 (24* 4)
mov r7.lo 0x0
mov r7.hi 0x0
add r4 r4 r7
addc r5 r5 0
mov r7.lo 0x0
mov r7.hi 0x0
add r11 r9 r7
st r4 r11 0
st r5 r11 4
lsr r3 r3 6
and r3 r3 0x1
cmp.eq p0 r3 1
ld.p0 r4 r1 (((15) * 4 * 4) + 18 * 4)
ld.p0 r5 r1 (((15) * 4 * 4) + 19 * 4)
mov.p0 r7.lo 0x0
mov.p0 r7.hi 0x0
st.p0 r7 r8 (24* 4)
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
add.p0 r11 r9 r7
st.p0 r4 r11 0
st.p0 r5 r11 4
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
ld r10 r1 (21* 4)
mov r11.lo 0x084b
mov r11.hi 0x0000
nop.2
lsr r10 r10 16
and r0 r10 0x3
lsr r10 r10 4
and r7 r10 0x7f
lsr r10 r10 8
and r3 r10 0x1
lsl r0 r0 25
lsl r7 r7 18
lsl r3 r3 27
or r11 r11 r0
or r11 r11 r7
or r11 r11 r3
ld r10 r1 (22* 4)
mov r12.lo 0x088b
mov r12.hi 0x0000
nop.2
lsr r10 r10 16
and r0 r10 0x3
lsr r10 r10 12
and r3 r10 0x1
lsl r0 r0 25
lsl r3 r3 27
or r12 r12 r0
or r12 r12 r3
ld r10 r1 (23* 4)
mov r2.lo 0x08c3
mov r2.hi 0x2000
nop.2
lsr r10 r10 16
and r0 r10 0x3
lsr r10 r10 4
and r7 r10 0x7f
lsr r10 r10 8
and r3 r10 0x1
lsl r0 r0 25
lsl r7 r7 18
lsl r3 r3 27
or r2 r2 r0
or r2 r2 r7
or r2 r2 r3
ld r10 r1 (24* 4)
mov r5.lo 0x1003
mov r5.hi 0x2000
nop.2
lsr r10 r10 16
and r0 r10 0x3
lsr r10 r10 4
and r7 r10 0x7f
lsr r10 r10 8
and r3 r10 0x1
lsl r0 r0 25
lsl r7 r7 18
lsl r3 r3 27
or r5 r5 r0
or r5 r5 r7
or r5 r5 r3
ld r3 r1 (26* 4)
ld r15 r1 (27* 4)
ld r0 r1 (((15) * 4 * 4) + 13 * 4)
mov r8.lo (200*16)
mov r8.hi (0x10)
st r11 r8 (0 * 4)
st r12 r8 (3 * 4)
st r2 r8 (6 * 4)
st r5 r8 (9 * 4)
add r3 r3 4
addc r15 r15 0
st r9 r8 (1 * 4)
st r6 r8 (4 * 4)
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_end
nop
nop
nop
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_in_addr_incr
mov r7.lo 0x0
mov r7.hi 0x0
st r7 r8 (26* 4)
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_loop_end:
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
mov r7.lo 0x8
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

fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_batch_in_addr_incr:
ld r0 r8 (15* 4)
ld r2 r1 (((15) * 4 * 4) + 13 * 4)
ld r11 r1 (((15) * 4 * 4) + 2 * 4)
ld r12 r1 (6 * 4)
ld r7 r1 (3 * 4)
ld r4 r1 (4 * 4)
ld r10 r1 (5 * 4)
sub r2 r2 r0
mov r5 r2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_buf_id_loop1:
cmp.gt p0 r5 0
sub.p0 r5 r5 1
add.p0 r11 r11 r12
b.p0 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_buf_id_loop1
nop
nop
nop
add r12 r11 r12
mov r5 r7
mov r0 r4
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_loop1:
cmp.gt p0 r11 0
sub.p0 r11 r11 1
add.p0 r7 r7 r10
addc.p0 r4 r4 0
b.p0 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_loop1
nop
nop
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_nxt_loop1:
cmp.gt p0 r12 0
sub.p0 r12 r12 1
add.p0 r5 r5 r10
addc.p0 r0 r0 0
b.p0 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0_data_in_addr_nxt_loop1
nop
nop
nop
ld r10 r1 (2 * 4)
nop.4
lsr r10 r10 4
and r10 r10 0x1
cmp.eq p0 r10 1
ld.p0 r11 r8 (26* 4)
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_ insts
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
## ld_info filter arg=['p0'] ##
## ld_info com_w=[1] max_obuf=[1] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[1] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[0] in_dtype=['uint8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x0
mov r2.hi 0x0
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fdc
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fdc
ewdma_dm_addr ewdma_dm_burst_addr=0x2fdc
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=18 cb=1 ewdma_total_line=36 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p1', 'p2', 'p3', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[1] max_obuf=[1] in_dtype=['uint8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x840
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fdb ebdma_dm_start_addr=0x2fac
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fdb ebdma_dm_start_addr=0x2fac
ebdma_dm_addr ebdma_dm_burst_addr=0x2fac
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
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000ffff
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fdc
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=0 wdma_prior_mode=1 wo_ewdma=0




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
bdma_layer_cfg0 max_inst_line_num=0x30 inst_per_round=1 gp_num=1 gp_size=16
bdma_pe_mask inst_line_num=0x30 pe64_en=0 pe_mask=0x00007fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x00008000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00007fff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fac cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fac cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='input:0' ##
## ld_info ci_h=81 ci_w=121 input_data_format=3 eidma_vcut=1 ##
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
eidma_layer_cfg0 eidma_p_width=121 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=3 eidma_outer_data_format=3 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=81 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=81 dm_dist=0x79
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x2649
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=1 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=3 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=1 gp_size=16
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=82 dcon_p_width=122 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=81 p_width=121 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8000
idma_layer_cfg3 idma_total_ci_num=1
idma_dm_dist type=0 index=0 loop_num=81 dm_dist=0x79
idma_dm_dist type=1 index=1 loop_num=1 dm_dist=0x2649
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x2649
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=48 cb=0 idma_sync_num_line=1 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=16
odma_layer_cfg1 odma_total_line=3840 odma_line_per_round=80 obuf_q_height=80 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_addr odma_dm_burst_addr=0x2650
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x78
odma_dm_dist type=0 index=1 loop_num=80 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=48 dm_dist=0x2580
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=80 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
eodma_layer_cfg0 eodma_q_width=120 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_addr eodma_dm_burst_addr=0x2650
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=80 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=48 ext_dist=0x9600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=80 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x78
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x2580
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=48 dm_dist=0x2580
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=80 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer0_0:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 47
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_0
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_0
nop
nop
nop
ELSE_LABEL1_0:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_0:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_0
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000ffff
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fdc
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x30 inst_per_round=1 gp_num=1 gp_size=16
bdma_pe_mask inst_line_num=0x30 pe64_en=0 pe_mask=0x00007fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x00008000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00007fff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fac cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='input:0' ##
## ld_info ci_h=81 ci_w=121 input_data_format=3 eidma_vcut=1 ##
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
mov r0.lo 0x77
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=121 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=3 eidma_outer_data_format=3 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=81 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=81 dm_dist=0x79
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x2649
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=1 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=3 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=1 gp_size=16
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=82 dcon_p_width=122 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=81 p_width=121 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8000
idma_layer_cfg3 idma_total_ci_num=1
idma_dm_dist type=0 index=0 loop_num=81 dm_dist=0x79
idma_dm_dist type=1 index=1 loop_num=1 dm_dist=0x2649
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x2649
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=48 cb=0 idma_sync_num_line=1 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=16
odma_layer_cfg1 odma_total_line=3840 odma_line_per_round=80 obuf_q_height=80 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_addr odma_dm_burst_addr=0x2650
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x78
odma_dm_dist type=0 index=1 loop_num=80 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=48 dm_dist=0x2580
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=80 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
mov r0.lo 0x78
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=120 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_addr eodma_dm_burst_addr=0x2650
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=80 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=48 ext_dist=0x9600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=80 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x78
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x2580
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=48 dm_dist=0x2580
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=80 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_10_1:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 47
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_1
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_1
nop
nop
nop
ELSE_LABEL1_1:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_1:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_1
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000ffff
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fdc
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x30 inst_per_round=1 gp_num=1 gp_size=16
bdma_pe_mask inst_line_num=0x30 pe64_en=0 pe_mask=0x00007fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x00008000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00007fff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fac cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='input:0' ##
## ld_info ci_h=81 ci_w=121 input_data_format=3 eidma_vcut=1 ##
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
mov r0.lo 0x4a10
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=121 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=3 eidma_outer_data_format=3 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=81 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=81 dm_dist=0x79
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x2649
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=1 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=3 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=1 gp_size=16
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=1 dcon_p_height=82 dcon_p_width=122 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=81 p_width=121 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8000
idma_layer_cfg3 idma_total_ci_num=1
idma_dm_dist type=0 index=0 loop_num=81 dm_dist=0x79
idma_dm_dist type=1 index=1 loop_num=1 dm_dist=0x2649
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x2649
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=48 cb=0 idma_sync_num_line=1 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=16
odma_layer_cfg1 odma_total_line=3840 odma_line_per_round=80 obuf_q_height=80 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_addr odma_dm_burst_addr=0x2650
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x78
odma_dm_dist type=0 index=1 loop_num=80 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=48 dm_dist=0x2580
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=80 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
mov r0.lo 0x4b00
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=120 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_addr eodma_dm_burst_addr=0x2650
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=80 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=48 ext_dist=0x9600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=80 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x78
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x2580
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=48 dm_dist=0x2580
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=80 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_20_2:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 47
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_2
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_2
nop
nop
nop
ELSE_LABEL1_2:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_2:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_2
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000ffff
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fdc
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x30 inst_per_round=1 gp_num=1 gp_size=16
bdma_pe_mask inst_line_num=0x30 pe64_en=0 pe_mask=0x00007fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x00008000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00007fff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fdb bdma_dm_start_addr=0x2fac
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fac cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='input:0' ##
## ld_info ci_h=81 ci_w=121 input_data_format=3 eidma_vcut=1 ##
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
mov r0.lo 0x4a87
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=121 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=3 eidma_outer_data_format=3 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x2648 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=81 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=81 dm_dist=0x79
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x2649
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=1 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=3 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=1 gp_size=16
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=1 dcon_p_height=82 dcon_p_width=122 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=81 p_width=121 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x2648 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8000
idma_layer_cfg3 idma_total_ci_num=1
idma_dm_dist type=0 index=0 loop_num=81 dm_dist=0x79
idma_dm_dist type=1 index=1 loop_num=1 dm_dist=0x2649
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x79
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x2649
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=48 cb=0 idma_sync_num_line=1 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=16
odma_layer_cfg1 odma_total_line=3840 odma_line_per_round=80 obuf_q_height=80 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x4bcf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2650
odma_dm_addr odma_dm_burst_addr=0x2650
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x78
odma_dm_dist type=0 index=1 loop_num=80 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=48 dm_dist=0x2580
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=80 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
mov r0.lo 0x4b78
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=120 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x4bcf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2650
eodma_dm_addr eodma_dm_burst_addr=0x2650
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=80 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=48 ext_dist=0x9600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=80 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x78
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x2580
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=48 dm_dist=0x2580
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=80 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_c_outer_30_3:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 47
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_3
nop
nop
nop
ELSE_LABEL1_3:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=3 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=80 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=1 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00008000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=1 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0001 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_3
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 325 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__top.asm" 2
