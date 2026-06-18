# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_top.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_top.asm"
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_6449230231440309272__14_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x45
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x45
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0_batch_loop_end:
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
mov r7.lo 0x11c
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14 insts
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
## ld_info filter arg=['p240'] ##
## ld_info com_w=[2] max_obuf=[6] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[16] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xff40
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f40
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f40
ewdma_dm_addr ewdma_dm_burst_addr=0x2f40
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=96 cb=1 ewdma_total_line=192 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p241', 'p242', 'p243', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2] max_obuf=[6] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x6740
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2f3f ebdma_dm_start_addr=0x2f30
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2f3f ebdma_dm_start_addr=0x2f30
ebdma_dm_addr ebdma_dm_burst_addr=0x2f30
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=16 cb=1 ebdma_total_line=16 wo_bdma=0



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
wdma_layer_cfg0 max_param_line_num=96 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=96 pe64_en=0 pe_mask=0x000007df
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff820
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000001f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f40
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f40 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f40 cb=0 wdma_prior_mode=1 wo_ewdma=0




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
bdma_layer_cfg0 max_inst_line_num=0x8 inst_per_round=6 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x8 pe64_en=0 pe_mask=0x000007df
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f820
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000001f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f3f bdma_dm_start_addr=0x2f30
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f3f bdma_dm_start_addr=0x2f30
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f30 cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f30 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip4:0' ##
## ld_info ci_h=14 ci_w=38 input_data_format=2 eidma_vcut=0 ##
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
eidma_layer_cfg0 eidma_p_width=38 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x213f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x213f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x3b6
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=14 ext_dist=0x26
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x76c
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x3b60
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x26
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=14 dm_dist=0x4c
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=8 dm_dist=0x428
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x2140
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x4c
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=1 dcon_bottom=0 dcon_p_height=15 dcon_p_width=40 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=14 p_width=38 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x213f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x213f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0x7df
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x410
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x4c
idma_dm_dist type=0 index=1 loop_num=14 dm_dist=0x4c
idma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x428
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x2140
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x4c
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x26
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=104 odma_line_per_round=78 obuf_q_height=13 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x3867 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2140
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x3867 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2140
odma_dm_addr odma_dm_burst_addr=0x2140
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x26
odma_dm_dist type=0 index=1 loop_num=13 dm_dist=0x4c
odma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x3dc
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1728
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x000007df
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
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
mov r0.lo 0x0
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=38 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x3867 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2140
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x3867 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2140
eodma_dm_addr eodma_dm_burst_addr=0x2140
eodma_ext_dist type=0 index=0 cont_data=1 loop_num=13 ext_dist=0x26
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x3b6
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x76c
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=6 ext_dist=0x76c
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=13 dm_dist=0x4c
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x26
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x3dc
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=6 dm_dist=0x3dc
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1728
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=156 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x2c88
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=1 loop_num=13 ext_dist=0x26
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x3b6
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x76c
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0xed8
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=13 dm_dist=0x4c
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x26
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x3dc
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x3dc
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x7b8
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=52 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=13 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=6 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x000007df
pe_qmask qmask=0x003f icp=1 pe64_en=0 pe_mask=0x000007df
pe_start pe_mask_hi=0 pe_mask_lo=0x000007df

pe.wo.bdma pe64_en=0 pe_mask=0x000007df
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=13 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x000007df
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x000007df
pe_start pe_mask_hi=0 pe_mask_lo=0x000007df

pe.wo.bdma pe64_en=0 pe_mask=0x000007df
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=96 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=96 pe64_en=0 pe_mask=0x000007df
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff820
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000001f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f40
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f40 cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x8 inst_per_round=6 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x8 pe64_en=0 pe_mask=0x000007df
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f820
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000001f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f3f bdma_dm_start_addr=0x2f30
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f3f bdma_dm_start_addr=0x2f30
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f30 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


## ld_info eidma arg='fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip4:0' ##
## ld_info ci_h=13 ci_w=38 input_data_format=2 eidma_vcut=0 ##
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
mov r0.lo 0x1c8
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=38 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x1edf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x1edf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x3b6
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=13 ext_dist=0x26
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=8 ext_dist=0x76c
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x3b60
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x26
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=13 dm_dist=0x4c
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=8 dm_dist=0x3dc
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x1ee0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x4c
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=2 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=1 dcon_bottom=1 dcon_p_height=14 dcon_p_width=40 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=13 p_width=38 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1edf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1edf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0x7df
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x410
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x4c
idma_dm_dist type=0 index=1 loop_num=13 dm_dist=0x4c
idma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x3dc
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x1ee0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x4c
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x26
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=2 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=96 odma_line_per_round=72 obuf_q_height=12 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x343f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x1ee0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x343f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x1ee0
odma_dm_addr odma_dm_burst_addr=0x1ee0
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x26
odma_dm_dist type=0 index=1 loop_num=12 dm_dist=0x4c
odma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x390
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x1560
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x000007df
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=72 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
mov r0.lo 0x1ee
mov r0.hi 0x0
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=38 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x343f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1ee0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x343f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x1ee0
eodma_dm_addr eodma_dm_burst_addr=0x1ee0
eodma_ext_dist type=0 index=0 cont_data=1 loop_num=12 ext_dist=0x26
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x3b6
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x76c
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=6 ext_dist=0x76c
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=12 dm_dist=0x4c
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x26
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x390
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=6 dm_dist=0x390
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x1560
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=144 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x2c88
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=1 loop_num=12 ext_dist=0x26
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x3b6
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x76c
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0xed8
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=12 dm_dist=0x4c
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x26
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x390
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x390
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x720
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=48 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=12 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=6 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x000007df
pe_qmask qmask=0x003f icp=1 pe64_en=0 pe_mask=0x000007df
pe_start pe_mask_hi=0 pe_mask_lo=0x000007df

pe.wo.bdma pe64_en=0 pe_mask=0x000007df
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=12 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x000007df
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00000410
pe_ci_num ci_num=16 pe64_en=0 pe_mask=0x000007df
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x000007df
pe_start pe_mask_hi=0 pe_mask_lo=0x000007df

pe.wo.bdma pe64_en=0 pe_mask=0x000007df
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__14_top.asm" 2
