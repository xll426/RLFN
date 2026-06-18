fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272_ insts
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
## ld_info filter arg=['p0'] ##
## ld_info com_w=[1] max_obuf=[1] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[1] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[0] in_dtype=['uint8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EWDMA_ADDR_INST_LO32_OFFT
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
ld  r6 r8 BATCH_CNT_OFFT
ld  r7 r1 CM_BATCH_NUM_OFFSET
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=18 cb=1 ewdma_total_line=36 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p1', 'p2', 'p3', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[1] max_obuf=[1] in_dtype=['uint8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
ld  r3 r8 EBDMA_ADDR_INST_LO32_OFFT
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
ld  r6 r8 BATCH_CNT_OFFT
ld  r7 r1 CM_BATCH_NUM_OFFSET
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=48 cb=1 ebdma_total_line=48 wo_bdma=0



## tile=1

## tile=1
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
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0                                     pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000ffff
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fdc
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fdc cb=0 wdma_prior_mode=1 wo_ewdma=0




##------ bdma ------
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld  r1 r8 R1_BACK
nop.3
ld  r6 r8 BATCH_CNT_OFFT
ld  r7 r1 CM_BATCH_NUM_OFFSET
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
mov r0.lo 0x0
mov r0.hi 0x0
add  r0 r3 r0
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
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer0_0:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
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
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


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
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_0:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_0
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0                                     pe_mask=0x0000ffff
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
mov r0.lo 0x77
mov r0.hi 0x0
add  r0 r3 r0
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
mov r0.lo 0x78
mov r0.hi 0x0
add  r0 r3 r0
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
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_10_1:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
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
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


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
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_1:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_1
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0                                     pe_mask=0x0000ffff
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
mov r0.lo 0x4a10
mov r0.hi 0x0
add  r0 r3 r0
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
mov r0.lo 0x4b00
mov r0.hi 0x0
add  r0 r3 r0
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
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_20_2:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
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
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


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
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_2:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_20_2
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma

## asm cutpoint

## tile=1
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=1 gp_size=16
wdma_param_cnt param_line_num=36 pe64_en=0                                     pe_mask=0x0000ffff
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
mov r0.lo 0x4a87
mov r0.hi 0x0
add  r0 r3 r0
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
mov r0.lo 0x4b78
mov r0.hi 0x0
add  r0 r3 r0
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
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 TILE_OFFT0
FOR_LABEL_i1_c_c_outer_30_3:

mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
nop.3
ld r12 r8 TILE_OFFT0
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
pe_end round_end=1 layer_end=0                             obuf_reuse=0 odma_rd_obuf=1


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
pe_end round_end=1 layer_end=1                             obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo HEAP_CM_BASE_LOW
mov r8.hi HEAP_CM_BASE_HIGH
ld r4 r8 TILE_OFFT0
nop.7
mov r10.lo 47
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_30_3
add.p0i r4 r4 1
st.p0i r4 r8 TILE_OFFT0
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop

