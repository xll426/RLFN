# 1 "lib_bb_gp7.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "lib_bb_gp7.asm"
LIB_BB_GP7_MAIN_LABLE :

    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_8_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_9_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_65793021889159015_4_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_NN_CON_3283304145974047820_4_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY_2_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_14_TOP_MAIN_LABLE
    nop
    nop
    nop
    return
    nop
    nop
    nop

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_8_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x3d
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x3d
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0_batch_loop_end:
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
mov r7.lo 0xfc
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8 insts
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
## ld_info filter arg=['p208'] ##
## ld_info com_w=[4] max_obuf=[4] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xa640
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


## ld_info factor arg=['p209', 'p210', 'p211', 'constant_prelu_slope_102', 'constant_prelu_rshift_11', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[4] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x5900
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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer0_8_268:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_344_8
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


b IF_OUT_LABEL1_292_8
nop
nop
nop
ELSE_LABEL1_344_8:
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


IF_OUT_LABEL1_292_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_8_268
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
FOR_LABEL_i3_outer_10_8_269:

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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_10_8_270:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_345_8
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


b IF_OUT_LABEL1_293_8
nop
nop
nop
ELSE_LABEL1_345_8:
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


IF_OUT_LABEL1_293_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_8_270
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
b.p0i FOR_LABEL_i3_outer_10_8_269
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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_20_8_271:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_346_8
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


b IF_OUT_LABEL1_294_8
nop
nop
nop
ELSE_LABEL1_346_8:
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


IF_OUT_LABEL1_294_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_8_271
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
FOR_LABEL_i2_outer_10_8_272:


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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_30_8_273:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_347_8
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


b IF_OUT_LABEL1_295_8
nop
nop
nop
ELSE_LABEL1_347_8:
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


IF_OUT_LABEL1_295_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_8_273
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
FOR_LABEL_i3_outer_40_8_274:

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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_40_8_275:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_348_8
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


b IF_OUT_LABEL1_296_8
nop
nop
nop
ELSE_LABEL1_348_8:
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


IF_OUT_LABEL1_296_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_8_275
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
b.p0i FOR_LABEL_i3_outer_40_8_274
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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_50_8_276:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_349_8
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


b IF_OUT_LABEL1_297_8
nop
nop
nop
ELSE_LABEL1_349_8:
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


IF_OUT_LABEL1_297_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_8_276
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
b.p0i FOR_LABEL_i2_outer_10_8_272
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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_60_8_277:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_350_8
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


b IF_OUT_LABEL1_298_8
nop
nop
nop
ELSE_LABEL1_350_8:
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


IF_OUT_LABEL1_298_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_8_277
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
FOR_LABEL_i3_outer_70_8_278:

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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_70_8_279:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_351_8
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


b IF_OUT_LABEL1_299_8
nop
nop
nop
ELSE_LABEL1_351_8:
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


IF_OUT_LABEL1_299_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_8_279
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
b.p0i FOR_LABEL_i3_outer_70_8_278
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


## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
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
FOR_LABEL_i1_c_c_outer_80_8_280:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_352_8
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


b IF_OUT_LABEL1_300_8
nop
nop
nop
ELSE_LABEL1_352_8:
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


IF_OUT_LABEL1_300_8:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_8_280
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8_top.asm" 2
# 33 "lib_bb_gp7.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_1054851657176525582_9_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x3e
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x3e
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0_batch_loop_end:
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
mov r7.lo 0x100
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9 insts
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
## ld_info filter arg=['p212'] ##
## ld_info com_w=[4] max_obuf=[4] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x1240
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_addr ewdma_dm_burst_addr=0x2940
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=864 cb=1 ewdma_total_line=1728 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p213', 'p214', 'p215', 'constant_prelu_slope_102', 'constant_prelu_rshift_11', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[4] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x5c00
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer0_9_281:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_353_9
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


b IF_OUT_LABEL1_301_9
nop
nop
nop
ELSE_LABEL1_353_9:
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


IF_OUT_LABEL1_301_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_9_281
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
FOR_LABEL_i3_outer_10_9_282:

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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_10_9_283:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_354_9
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


b IF_OUT_LABEL1_302_9
nop
nop
nop
ELSE_LABEL1_354_9:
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


IF_OUT_LABEL1_302_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_9_283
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
b.p0i FOR_LABEL_i3_outer_10_9_282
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_20_9_284:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_355_9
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


b IF_OUT_LABEL1_303_9
nop
nop
nop
ELSE_LABEL1_355_9:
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


IF_OUT_LABEL1_303_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_9_284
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
FOR_LABEL_i2_outer_10_9_285:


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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_30_9_286:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_356_9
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


b IF_OUT_LABEL1_304_9
nop
nop
nop
ELSE_LABEL1_356_9:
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


IF_OUT_LABEL1_304_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_9_286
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
FOR_LABEL_i3_outer_40_9_287:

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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_40_9_288:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_357_9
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


b IF_OUT_LABEL1_305_9
nop
nop
nop
ELSE_LABEL1_357_9:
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


IF_OUT_LABEL1_305_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_9_288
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
b.p0i FOR_LABEL_i3_outer_40_9_287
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_50_9_289:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_358_9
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


b IF_OUT_LABEL1_306_9
nop
nop
nop
ELSE_LABEL1_358_9:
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


IF_OUT_LABEL1_306_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_9_289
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
b.p0i FOR_LABEL_i2_outer_10_9_285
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_60_9_290:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_359_9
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


b IF_OUT_LABEL1_307_9
nop
nop
nop
ELSE_LABEL1_359_9:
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


IF_OUT_LABEL1_307_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_9_290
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
FOR_LABEL_i3_outer_70_9_291:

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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_70_9_292:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_360_9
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


b IF_OUT_LABEL1_308_9
nop
nop
nop
ELSE_LABEL1_360_9:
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


IF_OUT_LABEL1_308_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_9_292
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
b.p0i FOR_LABEL_i3_outer_70_9_291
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_8:0' ##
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
FOR_LABEL_i1_c_c_outer_80_9_293:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_361_9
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


b IF_OUT_LABEL1_309_9
nop
nop
nop
ELSE_LABEL1_361_9:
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


IF_OUT_LABEL1_309_9:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_9_293
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9_top.asm" 2
# 34 "lib_bb_gp7.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_65793021889159015_4_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x3f
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x3f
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0_batch_loop_end:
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
mov r7.lo 0x104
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4 insts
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
## ld_info filter arg=['p216'] ##
## ld_info com_w=[4] max_obuf=[4] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x7e40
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2940
ewdma_dm_addr ewdma_dm_burst_addr=0x2940
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=864 cb=1 ewdma_total_line=1728 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p217', 'p218', 'p219', 'constant_prelu_slope_102', 'constant_prelu_rshift_11', 'no_zero_point', 'no_lut', 'no_bias', 'p220', 'p221', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[4, 2] in_dtype=['int8', 'int8'] depthwise=[0, 1] ele_offset=[0, 0] co=[48, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x5f00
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer0_4_294:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_362_4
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


b IF_OUT_LABEL1_310_4
nop
nop
nop
ELSE_LABEL1_362_4:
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


IF_OUT_LABEL1_310_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer0_4_294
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
FOR_LABEL_i1_c_c_outer0_4_295:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_363_4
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


b IF_OUT_LABEL1_311_4
nop
nop
nop
ELSE_LABEL1_363_4:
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


IF_OUT_LABEL1_311_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_364_4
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


b IF_OUT_LABEL1_312_4
nop
nop
nop
ELSE_LABEL1_364_4:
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


IF_OUT_LABEL1_312_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_4_295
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
FOR_LABEL_i3_outer_10_4_296:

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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_10_4_297:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_365_4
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


b IF_OUT_LABEL1_313_4
nop
nop
nop
ELSE_LABEL1_365_4:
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


IF_OUT_LABEL1_313_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_10_4_297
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
FOR_LABEL_i1_c_c_outer_10_4_298:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_366_4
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


b IF_OUT_LABEL1_314_4
nop
nop
nop
ELSE_LABEL1_366_4:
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


IF_OUT_LABEL1_314_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_367_4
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


b IF_OUT_LABEL1_315_4
nop
nop
nop
ELSE_LABEL1_367_4:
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


IF_OUT_LABEL1_315_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_4_298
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
b.p0i FOR_LABEL_i3_outer_10_4_296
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_20_4_299:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_368_4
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


b IF_OUT_LABEL1_316_4
nop
nop
nop
ELSE_LABEL1_368_4:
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


IF_OUT_LABEL1_316_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_20_4_299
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
FOR_LABEL_i1_c_c_outer_20_4_300:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_369_4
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


b IF_OUT_LABEL1_317_4
nop
nop
nop
ELSE_LABEL1_369_4:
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


IF_OUT_LABEL1_317_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_370_4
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


b IF_OUT_LABEL1_318_4
nop
nop
nop
ELSE_LABEL1_370_4:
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


IF_OUT_LABEL1_318_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_4_300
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
FOR_LABEL_i2_outer_10_4_301:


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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_30_4_302:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_371_4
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


b IF_OUT_LABEL1_319_4
nop
nop
nop
ELSE_LABEL1_371_4:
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


IF_OUT_LABEL1_319_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_30_4_302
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
FOR_LABEL_i1_c_c_outer_30_4_303:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_372_4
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


b IF_OUT_LABEL1_320_4
nop
nop
nop
ELSE_LABEL1_372_4:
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


IF_OUT_LABEL1_320_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_373_4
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


b IF_OUT_LABEL1_321_4
nop
nop
nop
ELSE_LABEL1_373_4:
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


IF_OUT_LABEL1_321_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_4_303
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
FOR_LABEL_i3_outer_40_4_304:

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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_40_4_305:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_374_4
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


b IF_OUT_LABEL1_322_4
nop
nop
nop
ELSE_LABEL1_374_4:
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


IF_OUT_LABEL1_322_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_40_4_305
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
FOR_LABEL_i1_c_c_outer_40_4_306:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_375_4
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


b IF_OUT_LABEL1_323_4
nop
nop
nop
ELSE_LABEL1_375_4:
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


IF_OUT_LABEL1_323_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_376_4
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


b IF_OUT_LABEL1_324_4
nop
nop
nop
ELSE_LABEL1_376_4:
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


IF_OUT_LABEL1_324_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_4_306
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
b.p0i FOR_LABEL_i3_outer_40_4_304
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_50_4_307:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_377_4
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


b IF_OUT_LABEL1_325_4
nop
nop
nop
ELSE_LABEL1_377_4:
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


IF_OUT_LABEL1_325_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_50_4_307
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
FOR_LABEL_i1_c_c_outer_50_4_308:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_378_4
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


b IF_OUT_LABEL1_326_4
nop
nop
nop
ELSE_LABEL1_378_4:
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


IF_OUT_LABEL1_326_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_379_4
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


b IF_OUT_LABEL1_327_4
nop
nop
nop
ELSE_LABEL1_379_4:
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


IF_OUT_LABEL1_327_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_4_308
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
b.p0i FOR_LABEL_i2_outer_10_4_301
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_60_4_309:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_380_4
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


b IF_OUT_LABEL1_328_4
nop
nop
nop
ELSE_LABEL1_380_4:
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


IF_OUT_LABEL1_328_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_60_4_309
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
FOR_LABEL_i1_c_c_outer_60_4_310:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_381_4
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


b IF_OUT_LABEL1_329_4
nop
nop
nop
ELSE_LABEL1_381_4:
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


IF_OUT_LABEL1_329_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_382_4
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


b IF_OUT_LABEL1_330_4
nop
nop
nop
ELSE_LABEL1_382_4:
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


IF_OUT_LABEL1_330_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_4_310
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
FOR_LABEL_i3_outer_70_4_311:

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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_70_4_312:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_383_4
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


b IF_OUT_LABEL1_331_4
nop
nop
nop
ELSE_LABEL1_383_4:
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


IF_OUT_LABEL1_331_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_70_4_312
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
FOR_LABEL_i1_c_c_outer_70_4_313:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_384_4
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


b IF_OUT_LABEL1_332_4
nop
nop
nop
ELSE_LABEL1_384_4:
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


IF_OUT_LABEL1_332_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_385_4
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


b IF_OUT_LABEL1_333_4
nop
nop
nop
ELSE_LABEL1_385_4:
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


IF_OUT_LABEL1_333_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_4_313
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
b.p0i FOR_LABEL_i3_outer_70_4_311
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


## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_1054851657176525582_9:0' ##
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
FOR_LABEL_i1_c_outer_80_4_314:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 2
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_386_4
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


b IF_OUT_LABEL1_334_4
nop
nop
nop
ELSE_LABEL1_386_4:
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


IF_OUT_LABEL1_334_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer_80_4_314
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
FOR_LABEL_i1_c_c_outer_80_4_315:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_387_4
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


b IF_OUT_LABEL1_335_4
nop
nop
nop
ELSE_LABEL1_387_4:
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


IF_OUT_LABEL1_335_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_388_4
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


b IF_OUT_LABEL1_336_4
nop
nop
nop
ELSE_LABEL1_388_4:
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


IF_OUT_LABEL1_336_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_4_315
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4_top.asm" 2
# 35 "lib_bb_gp7.asm" 2
# 1 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_top.asm" 1
LIB_FUSED_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_NN_CON_3283304145974047820_4_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_top.asm" 2
# 1 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4.asm" 2
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x40
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x40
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
mov r7.lo 0x6000
mov r7.hi 0x54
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
mov r7.lo 0x2000
mov r7.hi 0x1c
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
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0_batch_loop_start:
bl fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0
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
b.p1i fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0_batch_loop_end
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
b.p1 fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0_batch_loop_end:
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
mov r7.lo 0x108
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

# 1 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0.asm" 1
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_lg0:
## fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4 insts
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
## ld_info filter arg=['p226'] ##
## ld_info com_w=[4] max_obuf=[6] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[0] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xea40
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



## tile=8

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer0_4_316:


## tile=8

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer0_4_317:


############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_outer0_4_318:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_389_4
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_389_4:
## ld_info factor arg=['no_bias', 'p222', 'p223', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p224', 'p225', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x6210
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2f6f ebdma_dm_start_addr=0x2f6c
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2f6f ebdma_dm_start_addr=0x2f6c
ebdma_dm_addr ebdma_dm_burst_addr=0x2f6c
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_390_4
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f6c cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_337_4
nop
nop
nop
ELSE_LABEL1_390_4:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f6c cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_337_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_391_4
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_391_4:
## ld_info eidma arg='fused_multiply_round_clip_cast_2:0' ##
## ld_info ci_h=20 ci_w=30 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r13 r8 (1 * 4)
ld r2 r8 (0 * 4)
mov r10.lo 8
mov r10.hi 0x0
mov r11.lo 1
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
 ld r12 r8 (20* 4)
 nop
 nop
 nop
 nop
 lsl r12 r12 6
 ld r11 r8 (18* 4)
 nop
 nop
 nop
 nop
 add r11 r12 r11
 mov r12.lo 4800
 mov r12.hi 0
 mul r11 r12 r11
 ld r12 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=30 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x12bf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x12bf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=20 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1e
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=20 dm_dist=0x3c
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0x4b0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x12c0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=80 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=20 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=20 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x12bf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x12bf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3c
idma_dm_dist type=0 index=1 loop_num=20 dm_dist=0x3c
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x4b0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x12c0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3c
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1e
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_392_4
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=20 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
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
pe_end round_end=1 layer_end=0 obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_338_4
nop
nop
nop
ELSE_LABEL1_392_4:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=20 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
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
pe_end round_end=1 layer_end=1 obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_338_4:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=40 odma_line_per_round=40 obuf_q_height=20 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_4:0' ##
## ld_info ci_h=20 ci_w=30 input_data_format=2 eidma_vcut=1 ##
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
 ld r12 r8 (20* 4)
 nop
 nop
 nop
 nop
 lsl r12 r12 6
 ld r11 r8 (18* 4)
 nop
 nop
 nop
 nop
 add r11 r12 r11
 mov r12.lo 4800
 mov r12.hi 0
 mul r11 r12 r11
 ld r12 r8 (19* 4)
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=30 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x12bf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x12bf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=20 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=20 dm_dist=0x1e
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x258
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x960
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x12c0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x258
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=20 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=20 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=20 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x12bf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x12bf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=20 dm_dist=0x1e
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x258
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x258
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=20 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_393_4
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_393_4:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f6c cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_394_4
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=20 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_339_4
nop
nop
nop
ELSE_LABEL1_394_4:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=20 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_339_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_395_4
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=40 odma_line_per_round=40 obuf_q_height=20 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x833f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x12c0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x833f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x12c0
odma_dm_addr odma_dm_burst_addr=0x12c0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=20 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_340_4
nop
nop
nop
ELSE_LABEL1_395_4:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=40 odma_line_per_round=40 obuf_q_height=20 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x833f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x12c0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x833f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x12c0
 ld r12 r8 (20* 4)
 mov r11.lo 240
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 4800
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x8340
mov r10.hi 0x0
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x12c0
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=20 dm_dist=0x5a0
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x78
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_340_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_396_4
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_396_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer0_4_318
add.p0i r4 r4 1
st.p0i r4 r8 (20* 4)
nop

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_397_4
nop
nop
nop
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
ELSE_LABEL1_397_4:
b.p0i ELSE_LABEL1_398_4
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
wdma_layer_cfg0 max_param_line_num=36 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




b IF_OUT_LABEL1_341_4
nop
nop
nop
ELSE_LABEL1_398_4:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_341_4:
ebdma.wo.bdma
## ld_info factor arg=['p227', 'p228', 'p229', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[6] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x6230
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2f6f ebdma_dm_start_addr=0x2f6c
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2f6f ebdma_dm_start_addr=0x2f6c
ebdma_dm_addr ebdma_dm_burst_addr=0x2f6c
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=48 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0xc inst_per_round=6 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0xc pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f6c cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=20 dcon_p_width=30 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=20 p_width=30 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x833f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x12c0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x833f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x12c0
idma_dm_addr idma_dm_burst_addr=0x12c0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=1 loop_num=20 dm_dist=0x5a0
idma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x3c
idma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x78
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x5a0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1e
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=240 odma_line_per_round=120 obuf_q_height=20 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xbb7f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x8340
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xbb7f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x8340
odma_dm_addr odma_dm_burst_addr=0x8340
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=20 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=12 dm_dist=0x960
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3840
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=120 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
 mov r11.lo 4800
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
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xbb7f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x8340
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xbb7f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x8340
eodma_dm_addr eodma_dm_burst_addr=0x8340
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=20 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=6 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=20 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x960
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=6 dm_dist=0x960
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3840
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=480 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x1000
mov r3.hi 0xe
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=20 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=6 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0xe1000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=20 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x960
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=6 dm_dist=0x960
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3840
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=480 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_c_outer0_4_319:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_399_4
nop
nop
nop
pe_layer_cfg0 dilate_k_height=2 k_height=2 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=20 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=24 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x003f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_342_4
nop
nop
nop
ELSE_LABEL1_399_4:
pe_layer_cfg0 dilate_k_height=2 k_height=2 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=20 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=24 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x003f icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_342_4:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_4_319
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
mov r10.lo 7
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer0_4_317
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 7
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer0_4_316
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

return
nop
nop
nop
# 196 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4.asm" 2
# 4 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4_top.asm" 2
# 36 "lib_bb_gp7.asm" 2
# 1 "fused_multiply_2_top.asm" 1
LIB_FUSED_MULTIPLY_2_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_2_top.asm" 2
# 1 "fused_multiply_2.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_2.asm" 2
fused_multiply_2:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x41
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x41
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
fused_multiply_2_lg0_batch_loop_start:
bl fused_multiply_2_lg0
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
b.p1i fused_multiply_2_lg0_batch_loop_end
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
b.p1 fused_multiply_2_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_2_lg0_batch_loop_end:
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
mov r7.lo 0x10c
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

# 1 "fused_multiply_2_lg0.asm" 1
fused_multiply_2_lg0:
## fused_multiply_2 insts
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
##subfunction:_multiply_constant_0_iint8_if16_of16_17817730546864535552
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
eidma_ext_dist ext_dist=1024 loop_num=31 cont_data=1 index=0 type=0
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eidma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x7c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu

mov r12 1
st r12 r8 0
_multiply_segment_17817730546864535552:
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
eidma_dm_buf_addr.p1 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x7c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_buf_addr.p1i eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x7c04 eidma_dm_end_addr_lo=0xf807 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=31 cont_data=0 index=0 type=0; mov r10.lo 0x7c00
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=62 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr.p1i eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xf808 eodma_dm_end_addr_lo=0x1f007 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_buf_addr.p1 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1f008 eodma_dm_end_addr_lo=0x2e807 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=62 cont_data=0 index=0 type=0; mov r10.lo 0xf800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cmp.gt p0 r12 2
eodma.ub.cu

cu.wo.eidma
cu.wo.eodma.p0

mov.p1 r0.lo 0x7c04
mov.p1 r0.hi 0x0
mov.p1i r0.lo 0x0
mov.p1i r0.hi 0x0
mov.p1 r2.lo 0xf008
mov.p1 r2.hi 0x1
mov.p1i r2.lo 0xf808
mov.p1i r2.hi 0x0
vmov v14.e0 0x34b2
bl _multiply_constant_0_iint8_if16_of16_17817730546864535552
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
b.p0 _multiply_segment_17817730546864535552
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
eidma_dm_buf_addr eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0 eidma_dm_end_addr_lo=0x7c03 eidma_dm_addr0_en=1 eidma_dm_addr1_en=1
eidma_dm_dist dm_dist=1024 loop_num=2 cont_data=0 index=0 type=0; mov r10.lo 0x800
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r2 r2 r10
eidma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eidma_burst wo_eodma=0 wo_idma=0 comb_line_num=1 eidma_sync_num_line=1 eidma_max_ptr=9 add_base_addr_en=1 ub_idma=0 eidma_cb_set_en=1 cb=0 eidma_ub_cu=0; st r2 r8 12

eidma.ub.cu
eodma.wo.cu

eodma_layer_cfg0 eodma_right_shift_amt=0 eodma_outer_data_format=2 eodma_inner_data_format=2 eodma_data_extract=1 eodma_q_width=1024
##eodma_ext_addr
mov ibus r6 r3
eodma_ext_dist ext_dist=1024 loop_num=62 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1f008 eodma_dm_end_addr_lo=0x2e807 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=62 cont_data=0 index=0 type=0; mov r10.lo 0xf800
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x7c04
mov r0.hi 0x0
mov r2.lo 0xf008
mov r2.hi 0x1
vmov v14.e0 0x34b2
bl _multiply_constant_0_iint8_if16_of16_17817730546864535552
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
eodma_ext_dist ext_dist=1024 loop_num=4 cont_data=1 index=0 type=0
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=1 type=1
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=2 type=2
eodma_ext_dist ext_dist=0 loop_num=1 cont_data=1 index=3 type=3
eodma_dm_buf_addr eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0xf808 eodma_dm_end_addr_lo=0x1f007 eodma_dm_addr0_en=1 eodma_dm_addr1_en=1
eodma_dm_dist dm_dist=1024 loop_num=4 cont_data=0 index=0 type=0; mov r10.lo 0x1000
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=1 type=1; mov r10.hi 0x0
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=2 type=2; add r6 r6 r10
eodma_dm_dist dm_dist=0 loop_num=1 cont_data=0 index=3 type=3
eodma_burst wo_odma=0 comb_line_num=1 eodma_sync_num_line=1 add_base_addr_en=1 ub_odma=0 ub_eidma=0; st r6 r8 16

cu.wo.eidma
cu.wo.eodma

mov r0.lo 0x0
mov r0.hi 0x0
mov r2.lo 0xf808
mov r2.hi 0x0
vmov v14.e0 0x34b2
bl _multiply_constant_0_iint8_if16_of16_17817730546864535552_last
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
_multiply_constant_0_iint8_if16_of16_17817730546864535552:
mov a0 r0
vldip0.int8 v0 a0 8 7; set eptr0 0 0 1 0; mov a2 r2
vldip0.int8 v1 a0 8 7
vldip0.int8 v2 a0 8 7
vldip0.int8 v3 a0 8 7
vldip0.int8 v4 a0 8 7; mov r6.lo 0x18a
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

_multiply_constant_0_iint8_if16_of16_17817730546864535552_segment:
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
vstip.f16 v20 a2 16 15; vfloat v0 v0 0; cmp.gt p0 r6 0
vstip.f16 v21 a2 16 15; vfloat v1 v1 0
vstip.f16 v22 a2 16 15; vfloat v2 v2 0
vstip.f16 v23 a2 16 15; vfloat v3 v3 0
vstip.f16 v24 a2 16 15; vfloat v4 v4 0
vstip.f16 v25 a2 16 15; vfloat v5 v5 0
vstip.f16 v26 a2 16 15; vfloat v6 v6 0; b.p0 _multiply_constant_0_iint8_if16_of16_17817730546864535552_segment
vstip.f16 v27 a2 16 15; vfloat v7 v7 0; sub r6 r6 1
vstip.f16 v28 a2 16 15; vfloat v8 v8 0
vstip.f16 v29 a2 16 15; vfloat v9 v9 0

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
vstip.f16 v20 a2 16 15; vfloat v0 v0 0
vstip.f16 v21 a2 16 15; vfloat v1 v1 0
vstip.f16 v22 a2 16 15; vfloat v2 v2 0
vstip.f16 v23 a2 16 15; vfloat v3 v3 0
vstip.f16 v24 a2 16 15; vfloat v4 v4 0
vstip.f16 v25 a2 16 15; vfloat v5 v5 0
vstip.f16 v26 a2 16 15; vfloat v6 v6 0
vstip.f16 v27 a2 16 15; vfloat v7 v7 0
vstip.f16 v28 a2 16 15
vstip.f16 v29 a2 16 15

vmul.f16 v20 v14.eptr0 v0
vmul.f16 v21 v14.eptr0 v1
vmul.f16 v22 v14.eptr0 v2
vmul.f16 v23 v14.eptr0 v3
vmul.f16 v24 v14.eptr0 v4
vmul.f16 v25 v14.eptr0 v5
vmul.f16 v26 v14.eptr0 v6
vmul.f16 v27 v14.eptr0 v7
nop.2
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15
vstip.f16 v26 a2 16 15
vstip.f16 v27 a2 16 15

return
nop
nop
nop

##input addr in r0, output addr in r2, constanst in v14.e0
_multiply_constant_0_iint8_if16_of16_17817730546864535552_last:
mov a0 r0
vldip0.int8 v0 a0 8 7; set eptr0 0 0 1 0; mov a2 r2
vldip0.int8 v1 a0 8 7
vldip0.int8 v2 a0 8 7
vldip0.int8 v3 a0 8 7
vldip0.int8 v4 a0 8 7; mov r6.lo 0x17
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

_multiply_constant_0_iint8_if16_of16_17817730546864535552_last_segment:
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
vstip.f16 v20 a2 16 15; vfloat v0 v0 0; cmp.gt p0 r6 0
vstip.f16 v21 a2 16 15; vfloat v1 v1 0
vstip.f16 v22 a2 16 15; vfloat v2 v2 0
vstip.f16 v23 a2 16 15; vfloat v3 v3 0
vstip.f16 v24 a2 16 15; vfloat v4 v4 0
vstip.f16 v25 a2 16 15; vfloat v5 v5 0
vstip.f16 v26 a2 16 15; vfloat v6 v6 0; b.p0 _multiply_constant_0_iint8_if16_of16_17817730546864535552_last_segment
vstip.f16 v27 a2 16 15; vfloat v7 v7 0; sub r6 r6 1
vstip.f16 v28 a2 16 15; vfloat v8 v8 0
vstip.f16 v29 a2 16 15; vfloat v9 v9 0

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
vstip.f16 v20 a2 16 15; vfloat v0 v0 0
vstip.f16 v21 a2 16 15; vfloat v1 v1 0
vstip.f16 v22 a2 16 15; vfloat v2 v2 0
vstip.f16 v23 a2 16 15; vfloat v3 v3 0
vstip.f16 v24 a2 16 15; vfloat v4 v4 0
vstip.f16 v25 a2 16 15; vfloat v5 v5 0
vstip.f16 v26 a2 16 15
vstip.f16 v27 a2 16 15
vstip.f16 v28 a2 16 15
vstip.f16 v29 a2 16 15

vmul.f16 v20 v14.eptr0 v0
vmul.f16 v21 v14.eptr0 v1
vmul.f16 v22 v14.eptr0 v2
vmul.f16 v23 v14.eptr0 v3
vmul.f16 v24 v14.eptr0 v4
vmul.f16 v25 v14.eptr0 v5
nop.4
vstip.f16 v20 a2 16 15
vstip.f16 v21 a2 16 15
vstip.f16 v22 a2 16 15
vstip.f16 v23 a2 16 15
vstip.f16 v24 a2 16 15
vstip.f16 v25 a2 16 15

return
nop
nop
nop
# 168 "fused_multiply_2.asm" 2
# 4 "fused_multiply_2_top.asm" 2
# 37 "lib_bb_gp7.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_top.asm" 1
LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_14_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_top.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14.asm" 2
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x42
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x42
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
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0_batch_loop_start:
bl fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0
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
b.p1i fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0_batch_loop_end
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
b.p1 fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0_batch_loop_end:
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
mov r7.lo 0x110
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

# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0.asm" 1
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_lg0:
## fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14 insts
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
## ld_info filter arg=['p230'] ##
## ld_info com_w=[2] max_obuf=[8] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[0] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xf340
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fd0
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fd0
ewdma_dm_addr ewdma_dm_burst_addr=0x2fd0
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=24 cb=1 ewdma_total_line=48 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p231', 'p232', 'p233', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2] max_obuf=[8] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x6530
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fcf ebdma_dm_start_addr=0x2fc0
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fcf ebdma_dm_start_addr=0x2fc0
ebdma_dm_addr ebdma_dm_burst_addr=0x2fc0
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=16 cb=1 ebdma_total_line=16 wo_bdma=0



## tile=10

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer0_4_320:


## tile=5

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer0_4_321:
eodma.ub.cu
cu.wo.eodma

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_400_4
nop
nop
nop
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
ELSE_LABEL1_400_4:
b.p0i ELSE_LABEL1_401_4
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
wdma_layer_cfg0 max_param_line_num=24 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=24 pe64_en=0 pe_mask=0x00000fff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fd0
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fd0 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fd0 cb=0 wdma_prior_mode=1 wo_ewdma=0




b IF_OUT_LABEL1_343_4
nop
nop
nop
ELSE_LABEL1_401_4:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=24 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=24 pe64_en=0 pe_mask=0x00000fff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fd0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fd0 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_343_4:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_402_4
nop
nop
nop
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
ELSE_LABEL1_402_4:
b.p0i ELSE_LABEL1_403_4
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
bdma_layer_cfg0 max_inst_line_num=0x8 inst_per_round=8 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x8 pe64_en=0 pe_mask=0x00000fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fcf bdma_dm_start_addr=0x2fc0
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fcf bdma_dm_start_addr=0x2fc0
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fc0 cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fc0 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_344_4
nop
nop
nop
ELSE_LABEL1_403_4:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x8 inst_per_round=8 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x8 pe64_en=0 pe_mask=0x00000fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fcf bdma_dm_start_addr=0x2fc0
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fcf bdma_dm_start_addr=0x2fc0
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fc0 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_344_4:
## ld_info eidma arg='fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_4:0' ##
## ld_info ci_h=16 ci_w=48 input_data_format=2 eidma_vcut=1 ##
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
 mov r11.lo 3840
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 48
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=48 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x8fff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x8fff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=16 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=12 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x1c2000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=4 dm_dist=0x30
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=16 dm_dist=0xc0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=12 dm_dist=0xc00
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x9000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xc0
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=4 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=16 dcon_p_width=48 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=16 p_width=48 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x8fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x8fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xfff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x820
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x60
idma_dm_dist type=0 index=1 loop_num=16 dm_dist=0xc0
idma_dm_dist type=2 index=2 loop_num=12 dm_dist=0xc00
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x9000
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xc0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x30
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=4 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=128 odma_line_per_round=128 obuf_q_height=16 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0xbfff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x9000
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0xbfff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x9000
odma_dm_addr odma_dm_burst_addr=0x9000
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x30
odma_dm_dist type=0 index=1 loop_num=16 dm_dist=0x60
odma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x600
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3000
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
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
 mov r11.lo 3840
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 48
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=48 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0xbfff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x9000
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0xbfff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x9000
eodma_dm_addr eodma_dm_burst_addr=0x9000
mov r3.lo 0x0
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=16 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x12c00
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=16 dm_dist=0x60
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x30
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x600
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=8 dm_dist=0x600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3000
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=256 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=2 k_height=2 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=8 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=24 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x00ff icp=1 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


## eodma.ub.cu
## cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 4
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer0_4_321
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


############ multiple tile codes of the same type are reused #############
## mov r8.lo (200*16)
## mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 9
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
eodma.ub.cu.p0
b.p0i FOR_LABEL_i2_outer0_4_320
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

return
nop
nop
nop
# 168 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14.asm" 2
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_14_top.asm" 2
# 37 "lib_bb_gp7.asm" 2
