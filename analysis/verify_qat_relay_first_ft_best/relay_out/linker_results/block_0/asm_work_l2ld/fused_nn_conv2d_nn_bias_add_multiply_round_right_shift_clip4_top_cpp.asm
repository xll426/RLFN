# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_top.asm"
LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP4_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_top.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4.asm" 2
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x43
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x43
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
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0_batch_loop_start:
bl fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0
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
b.p1i fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0_batch_loop_end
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
b.p1 fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0_batch_loop_end:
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
mov r7.lo 0x114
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

# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0.asm" 1
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_lg0:
## fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4 insts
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
## ld_info filter arg=['p234'] ##
## ld_info com_w=[8] max_obuf=[2] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[16] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[0] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xf640
mov r2.hi 0x6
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f70
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f70
ewdma_dm_addr ewdma_dm_burst_addr=0x2f70
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=72 cb=1 ewdma_total_line=144 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p235', 'p236', 'p237', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[8] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x6630
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2f6f ebdma_dm_start_addr=0x2f60
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2f6f ebdma_dm_start_addr=0x2f60
ebdma_dm_addr ebdma_dm_burst_addr=0x2f60
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=16 cb=1 ebdma_total_line=16 wo_bdma=0



## tile=1

## tile=7

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer0_4_322:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_404_4
nop
nop
nop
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
wdma_layer_cfg0 max_param_line_num=18 gp_num=8 gp_size=2
wdma_param_cnt param_line_num=18 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




b IF_OUT_LABEL1_345_4
nop
nop
nop
ELSE_LABEL1_404_4:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=18 gp_num=8 gp_size=2
wdma_param_cnt param_line_num=18 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_345_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_405_4
nop
nop
nop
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
bdma_layer_cfg0 max_inst_line_num=0x2 inst_per_round=2 gp_num=8 gp_size=2
bdma_pe_mask inst_line_num=0x2 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_346_4
nop
nop
nop
ELSE_LABEL1_405_4:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x2 inst_per_round=2 gp_num=8 gp_size=2
bdma_pe_mask inst_line_num=0x2 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_346_4:
## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14:0' ##
## ld_info ci_h=81 ci_w=31 input_data_format=2 eidma_vcut=1 ##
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
 mul r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x9cef eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x9cef eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=81 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=81 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=8 dm_dist=0x139e
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x9cf0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=2 s_vertical=2 gp_num=8 gp_size=2
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=81 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=81 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x9cef idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x9cef idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x5555
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0xaaaa
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=81 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x139e
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x9cf0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=8 gp_size=2
odma_layer_cfg1 odma_total_line=80 odma_line_per_round=80 obuf_q_height=40 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xc26f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x9cf0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xc26f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x9cf0
odma_dm_addr odma_dm_burst_addr=0x9cf0
odma_dm_dist type=1 index=0 loop_num=8 dm_dist=0xf
odma_dm_dist type=0 index=1 loop_num=40 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x12c0
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00005555
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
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
 ld r12 r8 (18* 4)
 mov r11.lo 15
 mov r11.hi 0
 nop
 nop
 mul r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=15 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xc26f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x9cf0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xc26f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x9cf0
eodma_dm_addr eodma_dm_burst_addr=0x9cf0
mov r3.lo 0x0
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=40 ext_dist=0x77
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=8 ext_dist=0x24b9
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x125c8
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x24b90
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=40 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=8 dm_dist=0xf
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x12c0
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x12c0
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2580
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=640 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=2 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=40 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=2 gp_num=8
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x00005555
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 6
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer0_4_322
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=18 gp_num=8 gp_size=2
wdma_param_cnt param_line_num=18 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x2 inst_per_round=2 gp_num=8 gp_size=2
bdma_pe_mask inst_line_num=0x2 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14:0' ##
## ld_info ci_h=81 ci_w=29 input_data_format=2 eidma_vcut=1 ##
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
mov r0.lo 0xd2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=29 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x92cf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x92cf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=81 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1d
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=81 dm_dist=0x3a
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=8 dm_dist=0x125a
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x92d0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3a
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=2 s_vertical=2 gp_num=8 gp_size=2
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=81 dcon_p_width=29 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=81 p_width=29 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x92cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x92cf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x5555
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0xaaaa
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3a
idma_dm_dist type=0 index=1 loop_num=81 dm_dist=0x3a
idma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x125a
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x92d0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3a
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1d
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=8 gp_size=2
odma_layer_cfg1 odma_total_line=80 odma_line_per_round=80 obuf_q_height=40 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xb5cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x92d0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xb5cf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x92d0
odma_dm_addr odma_dm_burst_addr=0x92d0
odma_dm_dist type=1 index=0 loop_num=8 dm_dist=0xe
odma_dm_dist type=0 index=1 loop_num=40 dm_dist=0x70
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x1180
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2300
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00005555
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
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
mov r0.lo 0x69
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=14 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xb5cf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x92d0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xb5cf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x92d0
eodma_dm_addr eodma_dm_burst_addr=0x92d0
mov r3.lo 0x0
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=40 ext_dist=0x77
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=8 ext_dist=0x24b9
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x125c8
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x24b90
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=40 dm_dist=0x70
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=8 dm_dist=0xe
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1180
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1180
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2300
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=640 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=2 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=40 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=2 gp_num=8
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x00005555
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1

## tile=7

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_20_4_323:

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=18 gp_num=8 gp_size=2
wdma_param_cnt param_line_num=18 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x2 inst_per_round=2 gp_num=8 gp_size=2
bdma_pe_mask inst_line_num=0x2 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14:0' ##
## ld_info ci_h=79 ci_w=31 input_data_format=2 eidma_vcut=1 ##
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
 mov r11.lo 19200
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x990f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x990f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=79 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=79 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=8 dm_dist=0x1322
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x9910
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=2 s_vertical=2 gp_num=8 gp_size=2
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=79 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=79 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x990f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x990f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x5555
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0xaaaa
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=79 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x1322
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x9910
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=8 gp_size=2
odma_layer_cfg1 odma_total_line=78 odma_line_per_round=78 obuf_q_height=39 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xbd9f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x9910
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xbd9f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x9910
odma_dm_addr odma_dm_burst_addr=0x9910
odma_dm_dist type=1 index=0 loop_num=8 dm_dist=0xf
odma_dm_dist type=0 index=1 loop_num=39 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x1248
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2490
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00005555
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=78 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
 mov r11.lo 15
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 4760
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=15 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xbd9f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x9910
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xbd9f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x9910
eodma_dm_addr eodma_dm_burst_addr=0x9910
mov r3.lo 0x0
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=39 ext_dist=0x77
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=8 ext_dist=0x24b9
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x125c8
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x24b90
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=39 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=8 dm_dist=0xf
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1248
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1248
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2490
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=624 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=2 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=39 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=2 gp_num=8
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x00005555
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=14 mac_boundary=6 pe64_en=0 pe_mask=0x0000aaaa
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 6
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_20_4_323
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=18 gp_num=8 gp_size=2
wdma_param_cnt param_line_num=18 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x2 inst_per_round=2 gp_num=8 gp_size=2
bdma_pe_mask inst_line_num=0x2 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14:0' ##
## ld_info ci_h=79 ci_w=29 input_data_format=2 eidma_vcut=1 ##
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
mov r0.lo 0x4bd2
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=29 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x8f2f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x8f2f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=79 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1d
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=79 dm_dist=0x3a
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=8 dm_dist=0x11e6
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x8f30
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3a
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=2 s_vertical=2 gp_num=8 gp_size=2
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=79 dcon_p_width=29 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=79 p_width=29 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x8f2f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x8f2f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x5555
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0xaaaa
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3a
idma_dm_dist type=0 index=1 loop_num=79 dm_dist=0x3a
idma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x11e6
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x8f30
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3a
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1d
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=8 gp_size=2
odma_layer_cfg1 odma_total_line=78 odma_line_per_round=78 obuf_q_height=39 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xb14f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x8f30
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xb14f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x8f30
odma_dm_addr odma_dm_burst_addr=0x8f30
odma_dm_dist type=1 index=0 loop_num=8 dm_dist=0xe
odma_dm_dist type=0 index=1 loop_num=39 dm_dist=0x70
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x1110
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2220
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00005555
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=78 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
mov r0.lo 0x1301
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=14 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xb14f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x8f30
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xb14f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x8f30
eodma_dm_addr eodma_dm_burst_addr=0x8f30
mov r3.lo 0x0
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=39 ext_dist=0x77
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=8 ext_dist=0x24b9
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x125c8
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x24b90
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=39 dm_dist=0x70
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=8 dm_dist=0xe
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1110
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1110
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2220
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=624 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=2 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=39 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=2 gp_num=8
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x00005555
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=12 mac_boundary=5 pe64_en=0 pe_mask=0x0000aaaa
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4.asm" 2
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip4_top.asm" 2
