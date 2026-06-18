fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_10881079051541393646__lg0:
## fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_10881079051541393646_ insts
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4 0x0
st r4 r8 TILE_OFFT0
st r4 r8 TILE_OFFT1
st r4 r8 TILE_OFFT2
st r4 r8 TILE_OFFT3
st r4 r8 TILE_OFFT4
st r4 r8 TILE_OFFT5
st r4 r8 TILE_OFFT6

## c_tile
## tile=1
## ld_info filter arg=['p320'] ##
## ld_info com_w=[4] max_obuf=[2] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EWDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0xe440
mov r2.hi 0x8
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2dc0
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2dc0
ewdma_dm_addr ewdma_dm_burst_addr=0x2dc0
ld  r6 r8 BATCH_CNT_OFFT
ld  r7 r1 CM_BATCH_NUM_OFFSET
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=288 cb=1 ewdma_total_line=576 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0



## tile=1

## tile=1

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_outer0_422:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_541
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_541:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_542
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_463
nop
nop
nop
ELSE_LABEL1_542:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_463:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_543
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_543:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=55 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=55 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=55 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xd52
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3548
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=220 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=55 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xd52
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3548
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_544
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_464
nop
nop
nop
ELSE_LABEL1_544:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_464:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=55 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=55 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=55 dm_dist=0x1f
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x6a9
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1aa4
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3548
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x6a9
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=55 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=55 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=55 dm_dist=0x1f
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x6a9
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x6a9
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=55 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_545
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_545:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_546
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_465
nop
nop
nop
ELSE_LABEL1_546:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_465:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_547
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
odma_dm_addr odma_dm_burst_addr=0x3548
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_466
nop
nop
nop
ELSE_LABEL1_547:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
 ld r12 r8 TILE_OFFT0
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13640
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7f48
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3548
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_466:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_548
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_548:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer0_422
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

##------ wdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
nop.3
ld  r6 r8 BATCH_CNT_OFFT
ld  r7 r1 CM_BATCH_NUM_OFFSET
nop.4
cmp.eq p0 r6 r7
nop.2
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x17f47 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3548
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x17f47 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3548
idma_dm_addr idma_dm_burst_addr=0x3548
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=55 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=216 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1950
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer0_423:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_549
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_467
nop
nop
nop
ELSE_LABEL1_549:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_467:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_423
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i3_outer_10_424:


############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT1
FOR_LABEL_i1_outer_10_425:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_550
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_550:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_551
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_468
nop
nop
nop
ELSE_LABEL1_551:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_468:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_552
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_552:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=55 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT1
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 TILE_OFFT0
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 29
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x36ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x36ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=55 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=55 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xdc0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3700
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=220 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=55 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x36ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x36ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xdc0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3700
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_553
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_469
nop
nop
nop
ELSE_LABEL1_553:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_469:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=55 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT1
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 TILE_OFFT0
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 29
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x36ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x36ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=55 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=55 dm_dist=0x20
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x6e0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1b80
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3700
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x6e0
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=55 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=55 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x36ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x36ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=55 dm_dist=0x20
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x6e0
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x6e0
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=55 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_554
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_554:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_555
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_470
nop
nop
nop
ELSE_LABEL1_555:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_470:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_556
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x180ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3700
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x180ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3700
odma_dm_addr odma_dm_burst_addr=0x3700
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_471
nop
nop
nop
ELSE_LABEL1_556:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x180ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3700
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x180ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3700
 ld r12 r8 TILE_OFFT1
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 14080
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x8100
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3700
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_471:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_557
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_557:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT1
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_10_425
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT1
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x180ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3700
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x180ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3700
idma_dm_addr idma_dm_burst_addr=0x3700
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=55 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=216 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1950
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 30
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT1
FOR_LABEL_i1_c_c_outer_10_426:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_558
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_472
nop
nop
nop
ELSE_LABEL1_558:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_472:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT1
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_426
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT1
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_10_424
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop


## asm cutpoint

## tile=1

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_outer_20_427:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_559
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_559:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_560
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_473
nop
nop
nop
ELSE_LABEL1_560:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_473:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_561
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_561:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=55 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 209
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=55 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=55 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xd52
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3548
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=220 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=55 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xd52
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3548
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_562
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_474
nop
nop
nop
ELSE_LABEL1_562:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_474:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=55 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 209
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3547 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=55 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=55 dm_dist=0x1f
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x6a9
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1aa4
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3548
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x6a9
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=55 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=55 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3547 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=55 dm_dist=0x1f
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x6a9
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x6a9
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=55 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_563
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_563:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_564
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_475
nop
nop
nop
ELSE_LABEL1_564:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=55 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_475:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_565
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
odma_dm_addr odma_dm_burst_addr=0x3548
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_476
nop
nop
nop
ELSE_LABEL1_565:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=110 odma_line_per_round=110 obuf_q_height=55 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17f47 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3548
 ld r12 r8 TILE_OFFT0
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13640
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7f48
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3548
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=55 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_476:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_566
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_566:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_20_427
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=1
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=55 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x17f47 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3548
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x17f47 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3548
idma_dm_addr idma_dm_burst_addr=0x3548
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=55 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=216 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1950
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_20_428:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_567
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_477
nop
nop
nop
ELSE_LABEL1_567:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_477:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_428
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1

## tile=1

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_outer_30_429:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_568
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_568:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_569
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_478
nop
nop
nop
ELSE_LABEL1_569:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_478:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_570
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_570:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=56 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 12720
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=56 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=56 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xd90
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3640
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=224 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xd90
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3640
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_571
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_479
nop
nop
nop
ELSE_LABEL1_571:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_479:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=56 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 12720
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=56 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=56 dm_dist=0x1f
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x6c8
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1b20
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3640
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x6c8
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=56 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=56 dm_dist=0x1f
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x6c8
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x6c8
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=56 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_572
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_572:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_573
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_480
nop
nop
nop
ELSE_LABEL1_573:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_480:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_574
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
odma_dm_addr odma_dm_burst_addr=0x3640
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_481
nop
nop
nop
ELSE_LABEL1_574:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
 ld r12 r8 TILE_OFFT0
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13888
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x8640
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3640
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_481:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_575
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_575:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_30_429
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1863f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3640
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1863f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3640
idma_dm_addr idma_dm_burst_addr=0x3640
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=56 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=216 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1950
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
mov r0.lo 0x32a0
mov r0.hi 0x0
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_30_430:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_576
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_482
nop
nop
nop
ELSE_LABEL1_576:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_482:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_430
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i3_outer_40_431:


############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT1
FOR_LABEL_i1_outer_40_432:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_577
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_577:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_578
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_483
nop
nop
nop
ELSE_LABEL1_578:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_483:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_579
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_579:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=56 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT1
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 TILE_OFFT0
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 12749
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x37ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x37ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=56 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=56 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xe00
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3800
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=224 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x37ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x37ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xe00
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3800
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_580
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_484
nop
nop
nop
ELSE_LABEL1_580:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_484:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=56 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT1
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 TILE_OFFT0
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 12749
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x37ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x37ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=56 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=56 dm_dist=0x20
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x700
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1c00
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3800
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x700
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=56 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x37ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x37ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=56 dm_dist=0x20
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x700
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x700
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=56 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_581
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_581:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_582
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_485
nop
nop
nop
ELSE_LABEL1_582:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_485:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_583
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x187ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3800
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x187ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3800
odma_dm_addr odma_dm_burst_addr=0x3800
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_486
nop
nop
nop
ELSE_LABEL1_583:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x187ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3800
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x187ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3800
 ld r12 r8 TILE_OFFT1
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 14336
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x8800
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3800
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_486:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_584
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_584:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT1
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_40_432
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT1
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x187ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3800
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x187ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3800
idma_dm_addr idma_dm_burst_addr=0x3800
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=56 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=216 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1950
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 12990
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT1
FOR_LABEL_i1_c_c_outer_40_433:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_585
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_487
nop
nop
nop
ELSE_LABEL1_585:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_487:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT1
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_40_433
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT1
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_40_431
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop


## asm cutpoint

## tile=1

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_outer_50_434:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_586
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_586:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_587
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_488
nop
nop
nop
ELSE_LABEL1_587:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_488:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_588
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_588:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=56 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 12929
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=56 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=56 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xd90
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3640
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=224 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xd90
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3640
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_589
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_489
nop
nop
nop
ELSE_LABEL1_589:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_489:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=56 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 12929
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x363f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=56 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=56 dm_dist=0x1f
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x6c8
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1b20
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3640
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x6c8
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=56 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=56 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x363f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=56 dm_dist=0x1f
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x6c8
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x6c8
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=56 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_590
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_590:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_591
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_490
nop
nop
nop
ELSE_LABEL1_591:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=56 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_490:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_592
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
odma_dm_addr odma_dm_burst_addr=0x3640
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_491
nop
nop
nop
ELSE_LABEL1_592:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=112 odma_line_per_round=112 obuf_q_height=56 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x1863f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3640
 ld r12 r8 TILE_OFFT0
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13888
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x8640
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3640
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=56 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_491:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_593
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_593:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_50_434
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=0 dcon_p_height=56 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=56 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x1863f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3640
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x1863f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3640
idma_dm_addr idma_dm_burst_addr=0x3640
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=56 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=216 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x329f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1950
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
mov r0.lo 0x3372
mov r0.hi 0x0
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x329f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1950
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1950
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x32a0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=432 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_50_435:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_594
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_492
nop
nop
nop
ELSE_LABEL1_594:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_492:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_50_435
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1

## tile=1

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_outer_60_436:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_595
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_595:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_596
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_493
nop
nop
nop
ELSE_LABEL1_596:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_493:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_597
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_597:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=53 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 25680
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=53 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=53 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xcd6
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3358
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=212 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=53 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xcd6
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3358
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_598
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_494
nop
nop
nop
ELSE_LABEL1_598:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_494:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=53 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 25680
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=53 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=53 dm_dist=0x1f
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x66b
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x19ac
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3358
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x66b
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=53 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=53 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=53 dm_dist=0x1f
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x66b
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x66b
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=53 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_599
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_599:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_600
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_495
nop
nop
nop
ELSE_LABEL1_600:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_495:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_601
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
odma_dm_addr odma_dm_burst_addr=0x3358
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_496
nop
nop
nop
ELSE_LABEL1_601:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
 ld r12 r8 TILE_OFFT0
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13144
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7158
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3358
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_496:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_602
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_602:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_60_436
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=1 dcon_left=0 dcon_bottom=1 dcon_p_height=54 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x17157 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3358
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x17157 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3358
idma_dm_addr idma_dm_burst_addr=0x3358
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=53 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=208 odma_line_per_round=104 obuf_q_height=52 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x30bf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x30bf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=52 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1860
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=104 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
mov r0.lo 0x6540
mov r0.hi 0x0
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x30bf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x30bf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1860
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1860
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=416 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1860
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1860
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=416 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_60_437:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_603
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_497
nop
nop
nop
ELSE_LABEL1_603:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_497:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_60_437
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=6

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i3_outer_70_438:


############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT1
FOR_LABEL_i1_outer_70_439:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_604
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_604:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_605
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_498
nop
nop
nop
ELSE_LABEL1_605:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_498:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_606
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_606:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=53 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT1
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 TILE_OFFT0
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 25709
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x34ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x34ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=53 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x20
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=53 dm_dist=0x40
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xd40
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3500
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=212 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=53 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x34ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x34ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x40
idma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xd40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3500
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x40
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_607
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_499
nop
nop
nop
ELSE_LABEL1_607:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_499:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=53 ci_w=32 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT1
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 TILE_OFFT0
 mov r10.lo 30
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 25709
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=32 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x34ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x34ff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=53 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=53 dm_dist=0x20
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x6a0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x1a80
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3500
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x6a0
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=53 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=53 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x34ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x34ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=53 dm_dist=0x20
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x6a0
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x6a0
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=53 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_608
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_608:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_609
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_500
nop
nop
nop
ELSE_LABEL1_609:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_500:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_610
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x172ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3500
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x172ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3500
odma_dm_addr odma_dm_burst_addr=0x3500
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_501
nop
nop
nop
ELSE_LABEL1_610:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x172ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3500
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x172ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3500
 ld r12 r8 TILE_OFFT1
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13568
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7300
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3500
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_501:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_611
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_611:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT1
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_70_439
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT1
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=1 dcon_p_height=54 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=32 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x172ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3500
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x172ff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3500
idma_dm_addr idma_dm_burst_addr=0x3500
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=53 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=208 odma_line_per_round=104 obuf_q_height=52 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x30bf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x30bf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=52 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1860
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=104 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 30
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 25950
 mov r11.hi 0
 add r0 r12 r11
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x30bf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x30bf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1860
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1860
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=416 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1860
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1860
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=416 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT1
FOR_LABEL_i1_c_c_outer_70_440:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT1
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_612
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_502
nop
nop
nop
ELSE_LABEL1_612:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_502:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT1
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_70_440
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT1
nop

eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer_70_438
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop


## asm cutpoint

## tile=1

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_outer_80_441:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_613
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_613:
## ld_info factor arg=['no_bias', 'p316', 'p317', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p318', 'p319', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x82f0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_614
nop
nop
nop
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_503
nop
nop
nop
ELSE_LABEL1_614:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_503:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo  0
mov r10.hi  0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_615
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_615:
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_:0' ##
## ld_info ci_h=53 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 25889
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=53 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x1f
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=53 dm_dist=0x3e
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xcd6
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3358
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=212 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=53 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x3e
idma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x3e
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xcd6
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3358
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x3e
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x1f
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


idma.ub.eidma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_616
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_504
nop
nop
nop
ELSE_LABEL1_616:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_504:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_5077980160178837657_:0' ##
## ld_info ci_h=53 ci_w=31 input_data_format=2 eidma_vcut=1 ##
##----------------eidma-------------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r13 r8 EIDMA_ADDR_INST_HI32_OFFT0
ld  r2 r8 EIDMA_ADDR_INST_LO32_OFFT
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
 ld r12 r8 TILE_OFFT0
 mov r11.lo 12288
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r10 r10 r12
 lsl r10 r10 15
 add r11 r10 r11
 mov r10.lo 4
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 mov r12.lo 25889
 mov r12.hi 0
 add r0 r11 r12
add  r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=31 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x3357 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=53 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=53 dm_dist=0x1f
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x66b
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x19ac
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3358
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x66b
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=8 cb=1 eidma_sync_num_line=53 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=53 dcon_p_width=31 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x3357 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0xf
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=8
idma_dm_dist type=0 index=0 loop_num=53 dm_dist=0x1f
idma_dm_dist type=1 index=1 loop_num=8 dm_dist=0x66b
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x66b
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=53 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_617
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_617:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_618
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_505
nop
nop
nop
ELSE_LABEL1_618:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=53 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=6 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_505:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_619
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
odma_dm_addr odma_dm_burst_addr=0x3358
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_506
nop
nop
nop
ELSE_LABEL1_619:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=106 odma_line_per_round=106 obuf_q_height=53 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x17157 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3358
 ld r12 r8 TILE_OFFT0
 nop
 nop
 nop
 nop
 lsl r12 r12 8
 mov r11.lo 13144
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x7158
mov r10.hi 0x1
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3358
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x20
odma_dm_dist type=0 index=1 loop_num=53 dm_dist=0x600
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x80
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=6 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=6 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_506:
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_620
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_620:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer_80_441
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

##------ wdma ------
wdma_layer_cfg0 max_param_line_num=144 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=144 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2dc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2dc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




ebdma.wo.bdma
## ld_info factor arg=['p321', 'p322', 'p323', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
mov r2.lo 0x8310
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2dbf ebdma_dm_start_addr=0x2dbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2dbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x4 inst_per_round=2 gp_num=4 gp_size=4
bdma_pe_mask inst_line_num=0x4 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2dbf bdma_dm_start_addr=0x2dbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2dbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=3 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=4 gp_size=4
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=1 dcon_bottom=1 dcon_p_height=54 dcon_p_width=32 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=53 p_width=31 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x17157 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3358
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x17157 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3358
idma_dm_addr idma_dm_burst_addr=0x3358
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xffff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1111
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x8888
idma_layer_cfg3 idma_total_ci_num=48
idma_dm_dist type=0 index=0 loop_num=53 dm_dist=0x600
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0x40
idma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x40
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x600
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x20
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=2 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=1 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=4 gp_size=4
odma_layer_cfg1 odma_total_line=208 odma_line_per_round=104 obuf_q_height=52 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x30bf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x30bf odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x0
odma_dm_addr odma_dm_burst_addr=0x0
odma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x1e
odma_dm_dist type=0 index=1 loop_num=52 dm_dist=0x78
odma_dm_dist type=2 index=2 loop_num=4 dm_dist=0x1860
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=104 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


## ld_info eodma arg=0 ##
##----------------eodma----------------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r5 r8 EODMA_ADDR_INST_HI32_OFFT
ld r2 r8 EODMA_ADDR_INST_LO32_OFFT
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
mov r0.lo 0x6612
mov r0.hi 0x0
add  r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=30 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x30bf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x30bf eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x0
eodma_dm_addr eodma_dm_burst_addr=0x0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1860
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1860
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=416 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0xb000
mov r3.hi 0x4
add  r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=4 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x25800
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4b000
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x78
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=4 dm_dist=0x1e
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1860
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1860
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x30c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=416 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_80_442:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_621
nop
nop
nop
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_507
nop
nop
nop
ELSE_LABEL1_621:
pe_layer_cfg0 dilate_k_height=3 k_height=3 k_width=3 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=1 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=4 gp_num=4
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00001111
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x0000ffff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=5 pe64_en=0 pe_mask=0x00008888
pe_ci_num ci_num=48 pe64_en=0 pe_mask=0x0000ffff
pe_qmask qmask=0x0003 icp=1 pe64_en=0 pe_mask=0x0000ffff
pe_start pe_mask_hi=0 pe_mask_lo=0x0000ffff

pe.wo.bdma pe64_en=0 pe_mask=0x0000ffff
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_507:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_80_442
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop

