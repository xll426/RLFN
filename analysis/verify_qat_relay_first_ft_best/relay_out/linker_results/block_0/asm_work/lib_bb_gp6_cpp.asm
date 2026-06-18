# 1 "lib_bb_gp6.asm"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/include/stdc-predef.h" 1 3 4
# 32 "<command-line>" 2
# 1 "lib_bb_gp6.asm"
LIB_BB_GP6_MAIN_LABLE :

    bl LIB_FUSED_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_NN_CON_3283304145974047820_3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY_3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_13_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_MAX_POOL2D_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_NN_MAX_POOL2D_CLIP3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_6449230231440309272__13_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_IMAGE_RESIZE2D3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_MULTIPLY_ROUND_RIGHT_5781753291463665775_3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_LUT3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY3_TOP_MAIN_LABLE
    nop
    nop
    nop
    bl LIB_FUSED_MULTIPLY_ROUND_CLIP_CAST_2_TOP_MAIN_LABLE
    nop
    nop
    nop
    return
    nop
    nop
    nop

# 1 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_top.asm" 1
LIB_FUSED_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_NN_CON_3283304145974047820_3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_top.asm" 2
# 1 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3.asm" 2
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x31
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x31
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
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0_batch_loop_start:
bl fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0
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
b.p1i fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0_batch_loop_end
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
b.p1 fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0_batch_loop_end:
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
mov r7.lo 0xcc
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

# 1 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0.asm" 1
fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_lg0:
## fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3 insts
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
## ld_info filter arg=['p175'] ##
## ld_info com_w=[4] max_obuf=[6] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0] winograd=[0] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x8140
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
FOR_LABEL_i2_outer0_3_250:


## tile=8

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer0_3_251:


############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_outer0_3_252:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_304_3
nop
nop
nop
ebdma.wo.bdma
ELSE_LABEL1_304_3:
## ld_info factor arg=['no_bias', 'p171', 'p172', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p173', 'p174', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4, 4] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x4ea0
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
b.p0i ELSE_LABEL1_305_3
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


b IF_OUT_LABEL1_265_3
nop
nop
nop
ELSE_LABEL1_305_3:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=4
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000000f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fff0
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f6c
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f6c cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_265_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_306_3
nop
nop
nop
eidma.wo.idma
ELSE_LABEL1_306_3:
## ld_info eidma arg='fused_multiply_round_clip_cast_3:0' ##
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
b.p0i ELSE_LABEL1_307_3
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


b IF_OUT_LABEL1_266_3
nop
nop
nop
ELSE_LABEL1_307_3:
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


IF_OUT_LABEL1_266_3:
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
## ld_info eidma arg='fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_65793021889159015_3:0' ##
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
b.p0i ELSE_LABEL1_308_3
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_308_3:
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
b.p0i ELSE_LABEL1_309_3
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


b IF_OUT_LABEL1_267_3
nop
nop
nop
ELSE_LABEL1_309_3:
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


IF_OUT_LABEL1_267_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_310_3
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


b IF_OUT_LABEL1_268_3
nop
nop
nop
ELSE_LABEL1_310_3:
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


IF_OUT_LABEL1_268_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_311_3
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_311_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 5
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer0_3_252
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
b.p0i ELSE_LABEL1_312_3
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
ELSE_LABEL1_312_3:
b.p0i ELSE_LABEL1_313_3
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




b IF_OUT_LABEL1_269_3
nop
nop
nop
ELSE_LABEL1_313_3:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=36 gp_num=4 gp_size=4
wdma_param_cnt param_line_num=36 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000000f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_269_3:
ebdma.wo.bdma
## ld_info factor arg=['p176', 'p177', 'p178', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[4] max_obuf=[6] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x4ec0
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
FOR_LABEL_i1_c_c_outer0_3_253:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 1
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_314_3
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


b IF_OUT_LABEL1_270_3
nop
nop
nop
ELSE_LABEL1_314_3:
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


IF_OUT_LABEL1_270_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_3_253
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
b.p0i FOR_LABEL_i3_outer0_3_251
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
b.p0i FOR_LABEL_i2_outer0_3_250
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

return
nop
nop
nop
# 196 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3.asm" 2
# 4 "fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3_top.asm" 2
# 57 "lib_bb_gp6.asm" 2
# 1 "fused_multiply_3_top.asm" 1
LIB_FUSED_MULTIPLY_3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_3_top.asm" 2
# 1 "fused_multiply_3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_3.asm" 2
fused_multiply_3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x32
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x32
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
fused_multiply_3_lg0_batch_loop_start:
bl fused_multiply_3_lg0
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
b.p1i fused_multiply_3_lg0_batch_loop_end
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
b.p1 fused_multiply_3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_3_lg0_batch_loop_end:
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
mov r7.lo 0xd0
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

# 1 "fused_multiply_3_lg0.asm" 1
fused_multiply_3_lg0:
## fused_multiply_3 insts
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
##subfunction:_multiply_constant_0_iint8_if16_of16_17817730571737569280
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
_multiply_segment_17817730571737569280:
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
vmov v14.e0 0x3801
bl _multiply_constant_0_iint8_if16_of16_17817730571737569280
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
b.p0 _multiply_segment_17817730571737569280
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
vmov v14.e0 0x3801
bl _multiply_constant_0_iint8_if16_of16_17817730571737569280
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
vmov v14.e0 0x3801
bl _multiply_constant_0_iint8_if16_of16_17817730571737569280_last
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
_multiply_constant_0_iint8_if16_of16_17817730571737569280:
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

_multiply_constant_0_iint8_if16_of16_17817730571737569280_segment:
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
vstip.f16 v26 a2 16 15; vfloat v6 v6 0; b.p0 _multiply_constant_0_iint8_if16_of16_17817730571737569280_segment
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
_multiply_constant_0_iint8_if16_of16_17817730571737569280_last:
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

_multiply_constant_0_iint8_if16_of16_17817730571737569280_last_segment:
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
vstip.f16 v26 a2 16 15; vfloat v6 v6 0; b.p0 _multiply_constant_0_iint8_if16_of16_17817730571737569280_last_segment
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
# 168 "fused_multiply_3.asm" 2
# 4 "fused_multiply_3_top.asm" 2
# 58 "lib_bb_gp6.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_top.asm" 1
LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_13_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_top.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13.asm" 2
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x33
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x33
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
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0_batch_loop_start:
bl fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0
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
b.p1i fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0_batch_loop_end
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
b.p1 fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0_batch_loop_end:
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
mov r7.lo 0xd4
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

# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0.asm" 1
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_lg0:
## fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13 insts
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
## ld_info filter arg=['p179'] ##
## ld_info com_w=[2] max_obuf=[8] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[48] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[0] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x8a40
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fd0
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fd0
ewdma_dm_addr ewdma_dm_burst_addr=0x2fd0
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=24 cb=1 ewdma_total_line=48 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p180', 'p181', 'p182', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2] max_obuf=[8] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x51c0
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
FOR_LABEL_i2_outer0_3_254:


## tile=5

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer0_3_255:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_315_3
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
ELSE_LABEL1_315_3:
b.p0i ELSE_LABEL1_316_3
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




b IF_OUT_LABEL1_271_3
nop
nop
nop
ELSE_LABEL1_316_3:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=24 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=24 pe64_en=0 pe_mask=0x00000fff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fd0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fd0 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_271_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_317_3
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
ELSE_LABEL1_317_3:
b.p0i ELSE_LABEL1_318_3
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


b IF_OUT_LABEL1_272_3
nop
nop
nop
ELSE_LABEL1_318_3:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x8 inst_per_round=8 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x8 pe64_en=0 pe_mask=0x00000fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fcf bdma_dm_start_addr=0x2fc0
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fcf bdma_dm_start_addr=0x2fc0
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fc0 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_272_3:
## ld_info eidma arg='fused_multiply_round_right_shift_clip_add_multiply_round_right_shift_clip_nn_con_3283304145974047820_3:0' ##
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


eodma.ub.cu
cu.wo.eodma

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 4
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer0_3_255
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 9
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer0_3_254
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

return
nop
nop
nop
# 168 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13.asm" 2
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13_top.asm" 2
# 59 "lib_bb_gp6.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_top.asm" 1
LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_top.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3.asm" 2
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x34
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x34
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
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0_batch_loop_start:
bl fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0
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
b.p1i fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0_batch_loop_end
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
b.p1 fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0_batch_loop_end:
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
mov r7.lo 0xd8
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

# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0.asm" 1
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_lg0:
## fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3 insts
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
## ld_info filter arg=['p183'] ##
## ld_info com_w=[8] max_obuf=[2] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[16] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[0] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x8d40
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f70
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f70
ewdma_dm_addr ewdma_dm_burst_addr=0x2f70
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=72 cb=1 ewdma_total_line=144 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p184', 'p185', 'p186', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[8] max_obuf=[2] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x52c0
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
FOR_LABEL_i3_outer0_3_256:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_319_3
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




b IF_OUT_LABEL1_273_3
nop
nop
nop
ELSE_LABEL1_319_3:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=18 gp_num=8 gp_size=2
wdma_param_cnt param_line_num=18 pe64_en=0 pe_mask=0x0000ffff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xffff0000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2f70
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2f70 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_273_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_320_3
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


b IF_OUT_LABEL1_274_3
nop
nop
nop
ELSE_LABEL1_320_3:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x2 inst_per_round=2 gp_num=8 gp_size=2
bdma_pe_mask inst_line_num=0x2 pe64_en=0 pe_mask=0x0000ffff
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00000003
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2f6f bdma_dm_start_addr=0x2f60
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2f60 cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_274_3:
## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13:0' ##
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
b.p0i FOR_LABEL_i3_outer0_3_256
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


## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13:0' ##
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
FOR_LABEL_i3_outer_20_3_257:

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


## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13:0' ##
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
b.p0i FOR_LABEL_i3_outer_20_3_257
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


## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13:0' ##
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
# 168 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3.asm" 2
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3_top.asm" 2
# 60 "lib_bb_gp6.asm" 2
# 1 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_top.asm" 1
LIB_FUSED_NN_MAX_POOL2D_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_NN_MAX_POOL2D_CLIP3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_top.asm" 2
# 1 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3.asm" 2
fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x35
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x35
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
fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0_batch_loop_start:
bl fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0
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
b.p1i fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0_batch_loop_end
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
b.p1 fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0_batch_loop_end:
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
mov r7.lo 0xdc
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

# 1 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0.asm" 1
fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_lg0:
## fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3 insts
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

## tile=1

## tile=1
## ld_info factor arg=['no_bias', 'p187', 'p188', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[1] max_obuf=[2] in_dtype=['int8'] depthwise=[1] ele_offset=[0] co=[1] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x53c0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fff ebdma_dm_start_addr=0x2ffc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fff ebdma_dm_start_addr=0x2ffc
ebdma_dm_addr ebdma_dm_burst_addr=0x2ffc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=1 wo_bdma=0


##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=16
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x00003fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000c000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x00003fff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2ffc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2ffc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2ffc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=16
odma_layer_cfg1 odma_total_line=400 odma_line_per_round=50 obuf_q_height=25 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x5f57 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x4978
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x5f57 odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x4978
odma_dm_addr odma_dm_burst_addr=0x4978
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x70
odma_dm_dist type=0 index=1 loop_num=25 dm_dist=0x70
odma_dm_dist type=2 index=2 loop_num=16 dm_dist=0xaf0
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x15e0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00003fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00002000
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=50 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
eodma_layer_cfg0 eodma_q_width=38 round_mode=0 eodma_const_mode=0 eodma_data_extract=3 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x5f57 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x4978
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x5f57 eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x4978
eodma_dm_addr eodma_dm_burst_addr=0x4978
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=25 ext_dist=0x26
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x3b6
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x3b6
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=14 ext_dist=0x3b6
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=25 dm_dist=0x70
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x70
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xaf0
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=14 dm_dist=0xaf0
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x15e0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=50 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x33f4
mov r3.hi 0x0
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=25 ext_dist=0x26
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x3b6
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x3b6
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x76c
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=25 dm_dist=0x70
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x70
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0xaf0
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0xaf0
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x15e0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=50 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i1_c_outer0_3_258:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_321_3
nop
nop
nop
## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3:0' ##
## ld_info ci_h=79 ci_w=119 input_data_format=2 eidma_vcut=0 ##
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
 mov r11.lo 18802
 mov r11.hi 0
 nop
 nop
 mul r0 r11 r12
add r0 r3 r0
addc r5 r5 0
nop.2
mov ibus r0 r2
mov ibus r5 r4
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x24b9
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=79 ext_dist=0x77
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x24b9
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4972
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x77
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=79 dm_dist=0xee
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x4972
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x4972
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xee
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=0 eidma_max_ptr=79 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


b IF_OUT_LABEL1_275_3
nop
nop
nop
ELSE_LABEL1_321_3:
## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip3:0' ##
## ld_info ci_h=79 ci_w=119 input_data_format=2 eidma_vcut=0 ##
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
 mov r11.lo 18802
 mov r11.hi 0
 nop
 nop
 mul r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=119 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x4971 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x4971 eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x24b9
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=79 ext_dist=0x77
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x24b9
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x4972
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x77
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=79 dm_dist=0xee
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x4972
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x4972
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xee
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=79 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


IF_OUT_LABEL1_275_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_322_3
nop
nop
nop
##----------------idma-------------------
idma_layer_cfg3 idma_total_ci_num=2
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0xee
idma_dm_dist type=0 index=1 loop_num=79 dm_dist=0xee
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0x4972
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x4972
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xee
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x77
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_276_3
nop
nop
nop
ELSE_LABEL1_322_3:
##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=7 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=3 gp_num=1 gp_size=16
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=79 dcon_p_width=118 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=79 p_width=118 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x4971 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x4971 idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0x7fff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x4000
idma_layer_cfg3 idma_total_ci_num=2
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0xee
idma_dm_dist type=0 index=1 loop_num=79 dm_dist=0xee
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0x4972
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x4972
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xee
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x77
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_276_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 7
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_323_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=7 k_height=7 k_width=7 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=3 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=25 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00003fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00002000
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x00007fff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x00007fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00007fff

pe.wo.bdma pe64_en=0 pe_mask=0x00007fff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_277_3
nop
nop
nop
ELSE_LABEL1_323_3:
pe_layer_cfg0 dilate_k_height=7 k_height=7 k_width=7 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=3 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=25 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=16 gp_num=1
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x00007fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00004000
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00003fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=5 mac_boundary=7 pe64_en=0 pe_mask=0x00002000
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x00007fff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x00007fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00007fff

pe.wo.bdma pe64_en=0 pe_mask=0x00007fff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_277_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 7
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_outer0_3_258
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

eodma.ub.cu
cu.wo.eodma
return
nop
nop
nop
# 168 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3.asm" 2
# 4 "fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3_top.asm" 2
# 61 "lib_bb_gp6.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_top.asm" 1
LIB_FUSED_NN_CONTRIB_CONV2D_WINOGRAD1D_WITHOUT_WEIGHT_TRANSFORM_NN_BIAS_ADD_MULTIPLY_6449230231440309272__13_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_top.asm" 2
# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13.asm" 2
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x36
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x36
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
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0_batch_loop_start:
bl fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0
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
b.p1i fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0_batch_loop_end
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
b.p1 fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0_batch_loop_end:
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
mov r7.lo 0xe0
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

# 1 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0.asm" 1
fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_lg0:
## fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13 insts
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
## ld_info filter arg=['p189'] ##
## ld_info com_w=[2] max_obuf=[6] depthwise=[0] dilation_h=[1] dilation_w=[1] ele_offset=[0] ci=[16] co=[16] repeat=1 round_repeat=1 tile_co=16 kw_scan_en=[0] winograd=[1] split_kh=[0] split_kw=[0] icp=[1] in_dtype=['int8'] full_size=1 interleave=[0] idma_full_size=[1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0x9640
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f40
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2f40
ewdma_dm_addr ewdma_dm_burst_addr=0x2f40
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=96 cb=1 ewdma_total_line=192 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0


## ld_info factor arg=['p190', 'p191', 'p192', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2] max_obuf=[6] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x53d0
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


## ld_info eidma arg='fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3:0' ##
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


## ld_info eidma arg='fused_nn_max_pool2d_multiply_round_right_shift_clip_nn_max_pool2d_clip3:0' ##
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
# 168 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13.asm" 2
# 4 "fused_nn_contrib_conv2d_winograd1d_without_weight_transform_nn_bias_add_multiply_6449230231440309272__13_top.asm" 2
# 62 "lib_bb_gp6.asm" 2
# 1 "fused_image_resize2d3_top.asm" 1
LIB_FUSED_IMAGE_RESIZE2D3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_image_resize2d3_top.asm" 2
# 1 "fused_image_resize2d3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_image_resize2d3.asm" 2
fused_image_resize2d3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x37
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x37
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
fused_image_resize2d3_lg0_batch_loop_start:
bl fused_image_resize2d3_lg0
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
b.p1i fused_image_resize2d3_lg0_batch_loop_end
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
b.p1 fused_image_resize2d3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_image_resize2d3_lg0_batch_loop_end:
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
mov r7.lo 0xe4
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

# 1 "fused_image_resize2d3_lg0.asm" 1
fused_image_resize2d3_lg0:
## fused_image_resize2d3 insts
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
##subfunction:resize_scale_adjust2_17817730575866793984_3
##subfunction:resize_bilinear_chw_iint8_oint8_17817730575866793984_3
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
bl resize_scale_adjust2_17817730575866793984_3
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
resize_segment_17817730575866793984_3:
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
bl resize_bilinear_chw_iint8_oint8_17817730575866793984_3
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
b.p0 resize_segment_17817730575866793984_3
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
bl resize_bilinear_chw_iint8_oint8_17817730575866793984_3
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
bl resize_bilinear_chw_iint8_oint8_17817730575866793984_3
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
resize_scale_adjust2_17817730575866793984_3:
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

resize_scale_adjust2_17817730575866793984_x_3:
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
vstip.int16.vpp0 v10 a0 16 15; vmov.p0 v6 r4; b.p0 resize_scale_adjust2_17817730575866793984_x_3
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

resize_scale_adjust2_17817730575866793984_y_3:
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
vstip.int16.vpp0 v10 a0 16 15; vmov.p0 v6 r4; b.p0 resize_scale_adjust2_17817730575866793984_y_3
vstip.int16.vpp1 v12 a0 16 15; sub.p0 r4 r4 r9
vstip.int16.vpp0 v11 a1 16 15; vcmp.lt.p0 vpp0 v16 v5
vstip.int16.vpp1 v13 a1 16 15; vcmp.lt.p0 vpp1 v16 v6

return
nop
nop
nop

##input addr r0, r1(sx,sy,wx,wy), output addr in r3, x_len in r2
##ih in r4, iw in r5, oc in r6, oh in r7, ow in r8
resize_bilinear_chw_iint8_oint8_17817730575866793984_3:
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
resize_bilinear_chw_iint8_oint8_17817730575866793984_height_3:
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

resize_bilinear_chw_iint8_oint8_17817730575866793984_width_3:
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
vld0.int8.vpp0 v3.i0 a4 0 0 v13.i0.3; vld1.int8.vpp0 v3.i2 a4 0 0 v13.i2.3; b.p0i resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_last_3
vld0.int8.vpp1 v5.i0 a3 0 0 v14.i0.3; vld1.int8.vpp1 v5.i2 a3 0 0 v14.i2.3; add.p3 r13 r12 0
vld0.int8.vpp1 v7.i0 a4 0 0 v14.i0.3; vld1.int8.vpp1 v7.i2 a4 0 0 v14.i2.3; add.p3i r13 r12 r13
mov a3 r12

resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_3:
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
b.p0 resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_3
sub.p0 r14 r14 1
vstip.int8.vpp0 v20 a5 8 7; mov a3 r12
vst.int8.vpp1 v24 a5 0 7; mov a5 r11

resize_bilinear_chw_iint8_oint8_17817730575866793984_channel_last_3:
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
vmov vpp3 v23; b.p0 resize_bilinear_chw_iint8_oint8_17817730575866793984_width_3
sub.p0 r10 r10 r9
vstip.int8.vpp2 v20 a5 8 7; vmov.vpp0i v26 0; mov r13 16
vst.int8.vpp3 v24 a5 0 7; vmov.vpp1i v27 0; add.p0 r11 r11 r13

cmp.gt p0 r15 0
mul r10 r8 1
nop
b.p0 resize_bilinear_chw_iint8_oint8_17817730575866793984_height_3
sub.p0 r15 r15 1
add.p0 r3 r3 r10
nop

return
nop
nop
nop
# 168 "fused_image_resize2d3.asm" 2
# 4 "fused_image_resize2d3_top.asm" 2
# 63 "lib_bb_gp6.asm" 2
# 1 "fused_multiply_round_right_shift_clip3_top.asm" 1
LIB_FUSED_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_round_right_shift_clip3_top.asm" 2
# 1 "fused_multiply_round_right_shift_clip3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_round_right_shift_clip3.asm" 2
fused_multiply_round_right_shift_clip3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x38
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x38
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
fused_multiply_round_right_shift_clip3_lg0_batch_loop_start:
bl fused_multiply_round_right_shift_clip3_lg0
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
b.p1i fused_multiply_round_right_shift_clip3_lg0_batch_loop_end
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
b.p1 fused_multiply_round_right_shift_clip3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_round_right_shift_clip3_lg0_batch_loop_end:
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
mov r7.lo 0xe8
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

# 1 "fused_multiply_round_right_shift_clip3_lg0.asm" 1
fused_multiply_round_right_shift_clip3_lg0:
## fused_multiply_round_right_shift_clip3 insts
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
## ld_info factor arg=['no_bias', 'p193', 'p194', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[1] max_obuf=[2] in_dtype=['int8'] depthwise=[1] ele_offset=[0] co=[1] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x54d0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fff ebdma_dm_start_addr=0x2fff
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fff ebdma_dm_start_addr=0x2fff
ebdma_dm_addr ebdma_dm_burst_addr=0x2fff
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ebdma_burst.p0 ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=1 cb=1 ebdma_total_line=1 wo_bdma=0



## tile=2

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer0_3_259:


## tile=3

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer0_3_260:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_324_3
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
ELSE_LABEL1_324_3:
b.p0i ELSE_LABEL1_325_3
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
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=10
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x000003ff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fc00
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x000003ff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2fff
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2fff
bdma_burst.p0 ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fff cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1
bdma_burst.p0i ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fff cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


b IF_OUT_LABEL1_278_3
nop
nop
nop
ELSE_LABEL1_325_3:
##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=10
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x000003ff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fc00
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x000003ff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2fff
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2fff
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fff cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


IF_OUT_LABEL1_278_3:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=10
odma_layer_cfg1 odma_total_line=864 odma_line_per_round=108 obuf_q_height=54 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x437f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x21c0
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x437f odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x21c0
odma_dm_addr odma_dm_burst_addr=0x21c0
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x50
odma_dm_dist type=0 index=1 loop_num=54 dm_dist=0x50
odma_dm_dist type=2 index=2 loop_num=16 dm_dist=0x10e0
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x21c0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x000003ff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=108 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
 mov r11.lo 12960
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 80
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=80 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x437f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x21c0
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x437f eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x21c0
eodma_dm_addr eodma_dm_burst_addr=0x21c0
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=14 ext_dist=0x9600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x50
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x50
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x10e0
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=14 dm_dist=0x10e0
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x21c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=108 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x3400
mov r3.hi 0x8
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=54 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x12c00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=54 dm_dist=0x50
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x50
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x10e0
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x10e0
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x21c0
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=108 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_c_outer0_3_261:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_326_3
nop
nop
nop
## ld_info eidma arg='fused_image_resize2d3:0' ##
## ld_info ci_h=54 ci_w=80 input_data_format=2 eidma_vcut=1 ##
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
 mov r11.lo 11264
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 (18* 4)
 mov r10.lo 12960
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 80
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
nop.2
mov ibus r0 r2
mov ibus r5 r4
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=54 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x12c00
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x50
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=54 dm_dist=0xa0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x21c0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x21c0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=0 eidma_max_ptr=54 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


b IF_OUT_LABEL1_279_3
nop
nop
nop
ELSE_LABEL1_326_3:
## ld_info eidma arg='fused_image_resize2d3:0' ##
## ld_info ci_h=54 ci_w=80 input_data_format=2 eidma_vcut=1 ##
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
 mov r11.lo 11264
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 (18* 4)
 mov r10.lo 12960
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 ld r11 r8 (19* 4)
 mov r10.lo 80
 mov r10.hi 0
 nop
 nop
 mul r11 r10 r11
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=80 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x21bf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x21bf eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=54 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x12c00
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x50
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=54 dm_dist=0xa0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x21c0
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x21c0
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=54 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


IF_OUT_LABEL1_279_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_327_3
nop
nop
nop
##----------------idma-------------------
idma_layer_cfg3 idma_total_ci_num=2
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0xa0
idma_dm_dist type=0 index=1 loop_num=54 dm_dist=0xa0
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0x21c0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x21c0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x50
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_280_3
nop
nop
nop
ELSE_LABEL1_327_3:
##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=1 gp_size=10
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=54 dcon_p_width=80 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=54 p_width=80 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x21bf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x21bf idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0x3ff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x200
idma_layer_cfg3 idma_total_ci_num=2
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0xa0
idma_dm_dist type=0 index=1 loop_num=54 dm_dist=0xa0
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0x21c0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x21c0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x50
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_280_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 7
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_328_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=10 gp_num=1
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x000003ff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x000003ff
pe_start pe_mask_hi=0 pe_mask_lo=0x000003ff

pe.wo.bdma pe64_en=0 pe_mask=0x000003ff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_281_3
nop
nop
nop
ELSE_LABEL1_328_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=54 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=10 gp_num=1
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x000003ff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x000003ff
pe_start pe_mask_hi=0 pe_mask_lo=0x000003ff

pe.wo.bdma pe64_en=0 pe_mask=0x000003ff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_281_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 7
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_3_261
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
mov r10.lo 2
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer0_3_260
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 1
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer0_3_259
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop


## asm cutpoint

## tile=1

## tile=3

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i3_outer_10_3_262:

##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=10
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x000003ff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000fc00
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x000003ff
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2fff
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fff bdma_dm_start_addr=0x2fff
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fff cb=0 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=1 gp_size=10
odma_layer_cfg1 odma_total_line=832 odma_line_per_round=104 obuf_q_height=52 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x40ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2080
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x40ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x2080
odma_dm_addr odma_dm_burst_addr=0x2080
odma_dm_dist type=1 index=0 loop_num=1 dm_dist=0x50
odma_dm_dist type=0 index=1 loop_num=52 dm_dist=0x50
odma_dm_dist type=2 index=2 loop_num=16 dm_dist=0x1040
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2080
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x000003ff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=104 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
 mov r11.lo 80
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 25920
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eodma_layer_cfg0 eodma_q_width=80 round_mode=0 eodma_const_mode=0 eodma_data_extract=1 eodma_inner_data_format=2 eodma_outer_data_format=2 eodma_right_shift_amt=0 eodma_const=0
mov ibus r0 r2
mov ibus r5 r4
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x40ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2080
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x40ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x2080
eodma_dm_addr eodma_dm_burst_addr=0x2080
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=14 ext_dist=0x9600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x50
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x50
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1040
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=14 dm_dist=0x1040
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2080
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=104 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x3400
mov r3.hi 0x8
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=52 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=1 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x9600
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x12c00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=52 dm_dist=0x50
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=1 dm_dist=0x50
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x1040
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=2 dm_dist=0x1040
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2080
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=104 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i1_c_c_outer_10_3_263:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_329_3
nop
nop
nop
## ld_info eidma arg='fused_image_resize2d3:0' ##
## ld_info ci_h=52 ci_w=80 input_data_format=2 eidma_vcut=1 ##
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
 ld r12 r8 (19* 4)
 mov r11.lo 11264
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 (18* 4)
 mov r10.lo 80
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 25920
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
nop.2
mov ibus r0 r2
mov ibus r5 r4
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=52 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x12c00
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x50
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=52 dm_dist=0xa0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x2080
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x2080
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=0 eidma_max_ptr=52 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


b IF_OUT_LABEL1_282_3
nop
nop
nop
ELSE_LABEL1_329_3:
## ld_info eidma arg='fused_image_resize2d3:0' ##
## ld_info ci_h=52 ci_w=80 input_data_format=2 eidma_vcut=1 ##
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
 ld r12 r8 (19* 4)
 mov r11.lo 11264
 mov r11.hi 0
 nop
 nop
 mul r11 r11 r12
 mov r10.lo 1
 mov r10.hi 0
 mul r12 r10 r12
 lsl r12 r12 16
 add r11 r12 r11
 ld r12 r8 (18* 4)
 mov r10.lo 80
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r12 r11 r12
 mov r11.lo 25920
 mov r11.hi 0
 add r0 r12 r11
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=80 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x207f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x207f eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=52 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x9600
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x12c00
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=2 dm_dist=0x50
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=52 dm_dist=0xa0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x2080
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x2080
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=52 cb=1 eidma_sync_num_line=2 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


IF_OUT_LABEL1_282_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.gt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_330_3
nop
nop
nop
##----------------idma-------------------
idma_layer_cfg3 idma_total_ci_num=2
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0xa0
idma_dm_dist type=0 index=1 loop_num=52 dm_dist=0xa0
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0x2080
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x2080
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x50
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_283_3
nop
nop
nop
ELSE_LABEL1_330_3:
##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=1 gp_size=10
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=52 dcon_p_width=80 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=52 p_width=80 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x207f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x207f idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0x3ff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x1
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x200
idma_layer_cfg3 idma_total_ci_num=2
idma_dm_dist type=1 index=0 loop_num=2 dm_dist=0xa0
idma_dm_dist type=0 index=1 loop_num=52 dm_dist=0xa0
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0x2080
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x2080
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xa0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x50
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=2 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_283_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (19* 4)
nop.4
mov r10.lo 7
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_331_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=10 gp_num=1
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x000003ff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x000003ff
pe_start pe_mask_hi=0 pe_mask_lo=0x000003ff

pe.wo.bdma pe64_en=0 pe_mask=0x000003ff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_284_3
nop
nop
nop
ELSE_LABEL1_331_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=52 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=10 gp_num=1
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000001
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x000003ff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000200
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x000003ff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x000003ff
pe_start pe_mask_hi=0 pe_mask_lo=0x000003ff

pe.wo.bdma pe64_en=0 pe_mask=0x000003ff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_284_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (19* 4)
nop.7
mov r10.lo 7
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer_10_3_263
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
b.p0i FOR_LABEL_i3_outer_10_3_262
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

return
nop
nop
nop
# 168 "fused_multiply_round_right_shift_clip3.asm" 2
# 4 "fused_multiply_round_right_shift_clip3_top.asm" 2
# 64 "lib_bb_gp6.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_top.asm" 1
LIB_FUSED_NN_CONV2D_NN_BIAS_ADD_MULTIPLY_ROUND_RIGHT_SHIFT_CLIP_MULTIPLY_ROUND_RIGHT_5781753291463665775_3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_top.asm" 2
# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3.asm" 2
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x39
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x39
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
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0_batch_loop_start:
bl fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0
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
b.p1i fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0_batch_loop_end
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
b.p1 fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0_batch_loop_end:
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
mov r7.lo 0xec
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

# 1 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0.asm" 1
fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_lg0:
## fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3 insts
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
## ld_info filter arg=['p195', 'p203'] ##
## ld_info com_w=[2, 2] max_obuf=[8, 6] depthwise=[0, 0] dilation_h=[1, 1] dilation_w=[1, 1] ele_offset=[0, 0] ci=[16, 16] co=[16, 48] repeat=1 round_repeat=1 tile_co=48 kw_scan_en=[0, 0] winograd=[0, 0] split_kh=[0, 0] split_kw=[0, 0] icp=[1, 1] in_dtype=['int8', 'int8'] full_size=1 interleave=[0, 0] idma_full_size=[1, 1] w_compress_en=1 ##
##------ ewdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (6 * 4)
mov r2.lo 0xa240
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
ewdma_dm_buf_addr ewdma_dm_addr1_en=0 ewdma_dm_addr0_en=1 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fc0
ewdma_dm_buf_addr ewdma_dm_addr1_en=1 ewdma_dm_addr0_en=0 ewdma_dm_end_addr=0x2fff ewdma_dm_start_addr=0x2fc0
ewdma_dm_addr ewdma_dm_burst_addr=0x2fc0
ld r6 r8 (15* 4)
ld r7 r1 (((15) * 4 * 4) + 13 * 4)
nop.4
cmp.eq p0 r6 r7
nop.2
ewdma_burst.p0 ub_wdma=0 decompress_en=0 add_base_addr_en=0x1 ewdma_cb_set_en=1 ewdma_max_ptr=32 cb=1 ewdma_total_line=64 ewdma_data_format=1 mask_add_base_addr_en=0x0 ewdma_prior_mode=0 wo_wdma=0



## tile=10

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (18* 4)
FOR_LABEL_i2_outer0_3_264:


## tile=5

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (19* 4)
FOR_LABEL_i3_outer0_3_265:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (18* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_332_3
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
ELSE_LABEL1_332_3:
b.p0i ELSE_LABEL1_333_3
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
wdma_layer_cfg0 max_param_line_num=8 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=8 pe64_en=0 pe_mask=0x00000fff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fcf wdma_dm_start_addr=0x2fc0
wdma_burst.p0 ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fc0 cb=1 wdma_prior_mode=1 wo_ewdma=0
wdma_burst.p0i ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




b IF_OUT_LABEL1_285_3
nop
nop
nop
ELSE_LABEL1_333_3:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=8 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=8 pe64_en=0 pe_mask=0x00000fff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fcf wdma_dm_start_addr=0x2fc0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fc0 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_285_3:
## ld_info factor arg=['p196', 'p197', 'p198', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2] max_obuf=[8] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[16] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x54e0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fbf ebdma_dm_start_addr=0x2fbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fbf ebdma_dm_start_addr=0x2fbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2fbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=16 wo_bdma=0


##------ bdma ------
bdma_layer_cfg0 max_inst_line_num=0x8 inst_per_round=8 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x8 pe64_en=0 pe_mask=0x00000fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fbf bdma_dm_start_addr=0x2fbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fbf bdma_dm_start_addr=0x2fbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
## ld_info eidma arg='fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_13:0' ##
## ld_info ci_h=16 ci_w=48 input_data_format=2 eidma_vcut=1 ##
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
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0x2fff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0x2fff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=1 index=0 cont_data=0 loop_num=4 ext_dist=0x9600
eidma_ext_dist type=0 index=1 cont_data=0 loop_num=16 ext_dist=0xf0
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=4 ext_dist=0x25800
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x96000
eidma_dm_dist type=1 index=0 cont_data=0 loop_num=4 dm_dist=0x30
eidma_dm_dist type=0 index=1 cont_data=0 loop_num=16 dm_dist=0xc0
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=4 dm_dist=0xc00
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0x3000
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0xc0
eidma_burst ub_idma=1 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=0 cb=0 eidma_sync_num_line=4 eidma_sync_end_en=0 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=16 dcon_p_width=48 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=16 p_width=48 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x2fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x2fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xfff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x820
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x60
idma_dm_dist type=0 index=1 loop_num=16 dm_dist=0xc0
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xc00
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x3000
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0xc0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x30
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=4 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=1 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=128 odma_line_per_round=128 obuf_q_height=16 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x5fff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3000
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x5fff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3000
odma_dm_addr odma_dm_burst_addr=0x3000
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x30
odma_dm_dist type=0 index=1 loop_num=16 dm_dist=0x300
odma_dm_dist type=2 index=2 loop_num=8 dm_dist=0x60
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.idma
odma.ub.bdma


pe_layer_cfg0 dilate_k_height=2 k_height=2 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=8 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=8 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x00ff icp=1 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_outer0_3_266:

ebdma.wo.bdma
## ld_info factor arg=['no_bias', 'p199', 'p200', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut', 'no_bias', 'p201', 'p202', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2, 2] max_obuf=[2, 2] in_dtype=['int8', 'int8'] depthwise=[1, 1] ele_offset=[0, 0] co=[1, 1] repeat=1 round_repeat=1 tile_co=16 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x55e0
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fbf ebdma_dm_start_addr=0x2fbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fbf ebdma_dm_start_addr=0x2fbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2fbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=2 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=6
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000003f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x00000fc0
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fbf bdma_dm_start_addr=0x2fbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fbf bdma_dm_start_addr=0x2fbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_334_3
nop
nop
nop
##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=16 dcon_p_width=48 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=16 p_width=48 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x5fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3000
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x5fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3000
idma_dm_addr idma_dm_burst_addr=0x3000
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0x3f
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x820
idma_layer_cfg3 idma_total_ci_num=4
idma_dm_dist type=0 index=0 loop_num=16 dm_dist=0x300
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xc0
idma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x30
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x60
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x60
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=32 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


b IF_OUT_LABEL1_286_3
nop
nop
nop
ELSE_LABEL1_334_3:
##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=16 dcon_p_width=48 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=16 p_width=48 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x5fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3000
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x5fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x3000
 ld r12 r8 (20* 4)
 mov r11.lo 192
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 12288
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x6000
mov r10.hi 0x0
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x3000
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x5f
mov r6.hi 0x0
mov ibus r4 r6
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0x3f
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x820
idma_layer_cfg3 idma_total_ci_num=4
idma_dm_dist type=0 index=0 loop_num=16 dm_dist=0x300
idma_dm_dist type=1 index=1 loop_num=2 dm_dist=0xc0
idma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x30
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x60
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x60
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=1 mask_auto_shift_depth=0 idma_num_round=1 cb=0 idma_sync_num_line=32 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


IF_OUT_LABEL1_286_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_335_3
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_335_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 3
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_336_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=0 obuf_reuse=1 odma_rd_obuf=1


b IF_OUT_LABEL1_287_3
nop
nop
nop
ELSE_LABEL1_336_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=2 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=32896 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=2 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x3 icp=1 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=1 obuf_reuse=1 odma_rd_obuf=1


IF_OUT_LABEL1_287_3:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=32 odma_line_per_round=32 obuf_q_height=16 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=1 odma_cb_set_en=0 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


eidma.wo.idma
## ld_info eidma arg='fused_multiply_round_right_shift_clip3:0' ##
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
 ld r12 r8 (20* 4)
 mov r11.lo 40
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 ld r11 r8 (18* 4)
 nop
 nop
 nop
 nop
 add r11 r12 r11
 mov r12.lo 3840
 mov r12.hi 0
 mul r11 r12 r11
 ld r12 r8 (19* 4)
 mov r10.lo 48
 mov r10.hi 0
 nop
 nop
 mul r12 r10 r12
 add r0 r11 r12
add r0 r3 r0
addc r5 r5 0
eidma_layer_cfg0 eidma_p_width=48 round_mode=0 eidma_const_mode=0 eidma_inner_data_format=2 eidma_outer_data_format=2 eidma_right_shift_amt=0 eidma_const=11552
mov ibus r0 r2
mov ibus r5 r4
eidma_dm_buf_addr eidma_dm_addr1_en=0 eidma_dm_addr0_en=1 eidma_dm_end_addr_lo=0xbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_buf_addr eidma_dm_addr1_en=1 eidma_dm_addr0_en=0 eidma_dm_end_addr_lo=0xbff eidma_dm_end_addr_hi=0x0 eidma_dm_start_addr=0x0
eidma_dm_addr eidma_dm_burst_addr=0x0
eidma_ext_dist type=0 index=0 cont_data=0 loop_num=16 ext_dist=0xf0
eidma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x9600
eidma_ext_dist type=2 index=2 cont_data=0 loop_num=2 ext_dist=0x12c00
eidma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x25800
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=16 dm_dist=0x30
eidma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x300
eidma_dm_dist type=2 index=2 cont_data=0 loop_num=2 dm_dist=0x600
eidma_dm_dist type=3 index=3 cont_data=0 loop_num=1 dm_dist=0xc00
eidma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x300
eidma_burst ub_idma=0 ub_eodma=0 eidma_ub_cu=0 add_base_addr_en=0x0 eidma_cb_set_en=1 eidma_max_ptr=4 cb=1 eidma_sync_num_line=16 eidma_sync_end_en=1 comb_line_num=1 eidma_cb_sel=0 wo_idma=0 wo_eodma=0


##----------------idma-------------------
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=16 dcon_p_width=48 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=16 p_width=48 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0xbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0xbff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x0
idma_dm_addr idma_dm_burst_addr=0x0
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=1 gp_pe_en=0 pe64_en=0 pe_mask=0x3f
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x820
idma_layer_cfg3 idma_total_ci_num=4
idma_dm_dist type=0 index=0 loop_num=16 dm_dist=0x30
idma_dm_dist type=1 index=1 loop_num=4 dm_dist=0x300
idma_dm_dist type=2 index=2 loop_num=1 dm_dist=0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x300
idma_burst ub_eidma=0 idma_icp=0 mask_auto_shift_channel=1 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=1 cb=1 idma_sync_num_line=16 idma_sync_end_en=1 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 3
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_337_3
nop
nop
nop
idma.ub.eidma
ELSE_LABEL1_337_3:
##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x1 inst_per_round=1 gp_num=1 gp_size=6
bdma_pe_mask inst_line_num=0x1 pe64_en=0 pe_mask=0x0000003f
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x00000fc0
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


bdma.ub.ebdma
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 3
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_338_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_288_3
nop
nop
nop
ELSE_LABEL1_338_3:
pe_layer_cfg0 dilate_k_height=1 k_height=1 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=1 dilate_height_mid=0 weight_width=1 layer_mode=5 relu_mode=0 bias_mode=0 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=0
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=2 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=1 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x1 icp=0 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff
pe_qmask qmask=0x2 icp=0 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_288_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 0
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_339_3
nop
nop
nop
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=32 odma_line_per_round=32 obuf_q_height=16 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x2fff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc00
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x6bff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x6000
odma_dm_addr odma_dm_burst_addr=0xc00
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x30
odma_dm_dist type=0 index=1 loop_num=16 dm_dist=0x300
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x60
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


b IF_OUT_LABEL1_289_3
nop
nop
nop
ELSE_LABEL1_339_3:
##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=32 odma_line_per_round=32 obuf_q_height=16 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x2fff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0xc00
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x6bff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x6000
 ld r12 r8 (20* 4)
 mov r11.lo 192
 mov r11.hi 0
 nop
 nop
 mul r12 r11 r12
 mov r11.lo 3072
 mov r11.hi 0
 add r4 r12 r11
mov r10.lo 0x3000
mov r10.hi 0x0
cmp.ge p0 r4 r10
nop.2
sub.p0 r4 r4 r10
mov r10.lo 0x6000
mov r10.hi 0x0
add.p0 r4 r4 r10
mov r6.lo 0x8f
mov r6.hi 0x0
mov ibus r4 r6
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x30
odma_dm_dist type=0 index=1 loop_num=16 dm_dist=0x300
odma_dm_dist type=2 index=2 loop_num=2 dm_dist=0x60
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=0 cb=0 odma_sync_num_line=1 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=0 half_obuf=0 wo_eodma=0
odma.ub.bdma


IF_OUT_LABEL1_289_3:
mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 3
mov r10.hi 0
cmp.eq p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_340_3
nop
nop
nop
odma.ub.idma
ELSE_LABEL1_340_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 3
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_outer0_3_266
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
b.p0i ELSE_LABEL1_341_3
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
ELSE_LABEL1_341_3:
b.p0i ELSE_LABEL1_342_3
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




b IF_OUT_LABEL1_290_3
nop
nop
nop
ELSE_LABEL1_342_3:
##------ wdma ------
wdma_layer_cfg0 max_param_line_num=24 gp_num=2 gp_size=6
wdma_param_cnt param_line_num=24 pe64_en=0 pe_mask=0x00000fff
wdma_param_cnt param_line_num=0 pe64_en=0 pe_mask=0xfffff000
wdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
wdma_dm_buf_addr wdma_dm_addr1_en=1 wdma_dm_addr0_en=1 wdma_dm_end_addr=0x2fff wdma_dm_start_addr=0x2fd0
wdma_burst ub_ewdma=0 wdma_burst_addr_en=0x0 wdma_dm_burst_addr=0x2fd0 cb=0 wdma_prior_mode=1 wo_ewdma=0




IF_OUT_LABEL1_290_3:
ebdma.wo.bdma
## ld_info factor arg=['p204', 'p205', 'p206', 'no_prelu', 'no_relu_shift', 'no_zero_point', 'no_lut'] ##
## ld_info com_w=[2] max_obuf=[6] in_dtype=['int8'] depthwise=[0] ele_offset=[0] co=[48] repeat=1 round_repeat=1 tile_co=48 ##
##------ ebdma ------
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
ld r3 r8 (9 * 4)
mov r2.lo 0x5600
mov r2.hi 0x9
mov r4.lo 0x0
mov r4.hi 0x0
nop.3
lsl r4 r4 4
add r4 r2 r4
mov ibus r4 r3
ebdma_dm_buf_addr ebdma_dm_addr1_en=0 ebdma_dm_addr0_en=1 ebdma_dm_end_addr=0x2fbf ebdma_dm_start_addr=0x2fbc
ebdma_dm_buf_addr ebdma_dm_addr1_en=1 ebdma_dm_addr0_en=0 ebdma_dm_end_addr=0x2fbf ebdma_dm_start_addr=0x2fbc
ebdma_dm_addr ebdma_dm_burst_addr=0x2fbc
ebdma_burst ebdma_ub_bdma=0 add_base_addr_en=0x1 ebdma_cb_set_en=1 ebdma_max_ptr=4 cb=1 ebdma_total_line=48 wo_bdma=0


##------ bdma ------
bdma.wo.odma
bdma_layer_cfg0 max_inst_line_num=0x18 inst_per_round=6 gp_num=2 gp_size=6
bdma_pe_mask inst_line_num=0x18 pe64_en=0 pe_mask=0x00000fff
bdma_pe_mask inst_line_num=0x0 pe64_en=0 pe_mask=0x0000f000
bdma_first_gp_mask pe64_en=0 first_gp_mask=0x0000003f
bdma_dm_buf_addr bdma_dm_addr1_en=0 bdma_dm_addr0_en=1 bdma_dm_end_addr=0x2fbf bdma_dm_start_addr=0x2fbc
bdma_dm_buf_addr bdma_dm_addr1_en=1 bdma_dm_addr0_en=0 bdma_dm_end_addr=0x2fbf bdma_dm_start_addr=0x2fbc
bdma_burst ub_pe=1 ub_ebdma=0 bdma_burst_addr_en=0x0 bdma_dm_burst_addr=0x2fbc cb=1 bdma_prior_mode=0 wo_ebdma=0 wo_odma=1


##----------------idma-------------------
idma.wo.odma
idma_layer_cfg0 dilate_k_height=1 idma_idata_format=2 round_mode=0 s_horizontal=1 s_vertical=1 gp_num=2 gp_size=6
idma_layer_cfg1 dcon_wmid=0 dcon_hmid=0 dcon_right=0 dcon_left=0 dcon_bottom=0 dcon_p_height=16 dcon_p_width=48 dcon_top=0
idma_layer_cfg2 dcon_const=0 dcon_mode=0 p_height=16 p_width=48 self_feed=0
idma_layer_cfg4 dcon_dtop=0 dcon_dbottom=0 dcon_dmid=0 p_depth=1 dcon_p_depth=1
idma_dm_buf_addr idma_dm_addr1_en=0 idma_dm_addr0_en=1 idma_dm_end_addr_lo=0x2fff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0xc00
idma_dm_buf_addr idma_dm_addr1_en=1 idma_dm_addr0_en=0 idma_dm_end_addr_lo=0x6bff idma_dm_end_addr_hi=0x0 idma_dm_start_addr=0x6000
idma_dm_addr idma_dm_burst_addr=0xc00
idma_pe_mask low_pe_en=0 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=1 pe64_en=0 pe_mask=0xfff
idma_pe_mask low_pe_en=1 high_pe_en=0 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x41
idma_pe_mask low_pe_en=0 high_pe_en=1 first_gp_pe_en=0 gp_pe_en=0 pe64_en=0 pe_mask=0x820
idma_layer_cfg3 idma_total_ci_num=16
idma_dm_dist type=0 index=1 loop_num=16 dm_dist=0x300
idma_dm_dist type=1 index=0 loop_num=4 dm_dist=0x60
idma_dm_dist type=2 index=2 loop_num=4 dm_dist=0xc0
idma_dm_dist type=3 index=3 loop_num=1 dm_dist=0x300
idma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0
idma_dm_dist type=0 index=0 loop_num=0 icp_dist_en=1 dm_dist=0x30
idma_burst ub_eidma=0 idma_icp=1 mask_auto_shift_channel=0 mask_auto_shift_block=0 mask_auto_shift_depth=0 idma_num_round=4 cb=0 idma_sync_num_line=0 idma_sync_end_en=0 idma_winograd_acc_en=0 wo_eidma=0 wo_odma=0


##------ odma ------
odma_layer_cfg0 pad_mode=0 pad_const=0 odma_k_height=0 odma_k_width=0 odma_idata_format=0 odma_layer_mode=0 gp_num=2 gp_size=6
odma_layer_cfg1 odma_total_line=384 odma_line_per_round=96 obuf_q_height=16 odma_pad_left=0 odma_pad_right=0 odma_pad_bottom=0 odma_pad_top=0
odma_dm_buf_addr odma_dm_addr1_en=0 odma_dm_addr0_en=1 odma_dm_end_addr_lo=0x53ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3000
odma_dm_buf_addr odma_dm_addr1_en=1 odma_dm_addr0_en=0 odma_dm_end_addr_lo=0x53ff odma_dm_end_addr_hi=0x0 odma_dm_start_addr=0x3000
odma_dm_addr odma_dm_burst_addr=0x3000
odma_dm_dist type=1 index=0 loop_num=2 dm_dist=0x30
odma_dm_dist type=0 index=1 loop_num=16 dm_dist=0x60
odma_dm_dist type=2 index=2 loop_num=24 dm_dist=0x600
odma_dm_dist type=0 index=0 loop_num=0 sync_dist_en=1 dm_dist=0x2400
odma_pe_mask low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
odma_pe_mask low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
odma_pe_mask low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
odma_burst ub_idma=0 ub_eodma=0 ub_bdma=1 odma_max_ptr=1 cb=1 odma_sync_num_line=96 dest_obuf=0 odma_cb_set_en=1 odma_rd_finish_per_round=1 odma_prior_mode=1 odma_sync_end_en=1 half_obuf=0 wo_eodma=0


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
eodma_dm_buf_addr eodma_dm_addr1_en=0 eodma_dm_addr0_en=1 eodma_dm_end_addr_lo=0x53ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x3000
eodma_dm_buf_addr eodma_dm_addr1_en=1 eodma_dm_addr0_en=0 eodma_dm_end_addr_lo=0x53ff eodma_dm_end_addr_hi=0x0 eodma_dm_start_addr=0x3000
eodma_dm_addr eodma_dm_burst_addr=0x3000
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=16 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=1 ext_dist=0x12c00
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=18 ext_dist=0x12c00
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=16 dm_dist=0x60
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x30
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x600
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=18 dm_dist=0x600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2400
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=192 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0
mov r3.lo 0x1800
mov r3.hi 0x15
add r0 r3 r0
addc r5 r5 0
mov ibus r0 r2
mov ibus r5 r4
eodma_ext_dist type=0 index=0 cont_data=0 loop_num=16 ext_dist=0xf0
eodma_ext_dist type=1 index=1 cont_data=0 loop_num=2 ext_dist=0x9600
eodma_ext_dist type=2 index=2 cont_data=0 loop_num=6 ext_dist=0x12c00
eodma_ext_dist type=3 index=3 cont_data=0 loop_num=1 ext_dist=0x70800
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=16 dm_dist=0x60
eodma_dm_dist type=1 index=1 cont_data=0 loop_num=2 dm_dist=0x30
eodma_dm_dist type=2 index=2 cont_data=0 loop_num=1 dm_dist=0x600
eodma_dm_dist type=3 index=3 cont_data=0 loop_num=6 dm_dist=0x600
eodma_dm_dist type=0 index=0 cont_data=0 loop_num=0 sync_dist_en=1 dm_dist=0x2400
eodma_burst ub_eidma=0 ub_odma=0 add_base_addr_en=0 eodma_prior_mode=0 cb=1 eodma_sync_num_line=192 comb_line_num=1 eodma_sync_end_en=1 eodma_cb_sel=0 wo_eidma=0 wo_odma=0 wo_cu=0



############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
mov r4.lo 0
mov r4.hi 0x0
st r4 r8 (20* 4)
FOR_LABEL_i1_c_c_outer0_3_267:

mov r8.lo (200*16)
mov r8.hi (0x10)
nop.3
ld r12 r8 (20* 4)
nop.4
mov r10.lo 3
mov r10.hi 0
cmp.lt p0 r12 r10
nop.2
b.p0i ELSE_LABEL1_343_3
nop
nop
nop
pe_layer_cfg0 dilate_k_height=2 k_height=2 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=6 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=8 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x003f icp=1 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=0 obuf_reuse=0 odma_rd_obuf=1


b IF_OUT_LABEL1_291_3
nop
nop
nop
ELSE_LABEL1_343_3:
pe_layer_cfg0 dilate_k_height=2 k_height=2 k_width=1 round_mode=1 scan_mode=0 s_horizontal=1 s_vertical=2 dilate_height_mid=0 weight_width=1 layer_mode=0 relu_mode=0 bias_mode=1 norm_mode=2 norm_width=0 pe_idata_format=2 winograd_en=0 zeropoint_en=0
pe_layer_cfg1 pad_mode=0 pad_const=0 q_height=16 pad_left=0 pad_right=0 pe_unalign=0 ped_unalign=0 qmask_ignore=1
pe_layer_cfg2 gp_size=6 gp_num=2
pe_num_obuf num_obuf=6 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=1 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000041
pe_attr low_pe_en=0 high_pe_en=1 effective_high_pe_en=0 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=0 effective_pe_en=1 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000fff
pe_attr low_pe_en=0 high_pe_en=0 effective_high_pe_en=1 effective_pe_en=0 im_boundary=7 mac_boundary=7 pe64_en=0 pe_mask=0x00000820
pe_ci_num ci_num=8 pe64_en=0 pe_mask=0x00000fff
pe_qmask qmask=0x003f icp=1 pe64_en=0 pe_mask=0x00000fff
pe_start pe_mask_hi=0 pe_mask_lo=0x00000fff

pe.wo.bdma pe64_en=0 pe_mask=0x00000fff
pe_end round_end=1 layer_end=1 obuf_reuse=0 odma_rd_obuf=1


IF_OUT_LABEL1_291_3:

############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (20* 4)
nop.7
mov r10.lo 3
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i1_c_c_outer0_3_267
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
mov r10.lo 4
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i3_outer0_3_265
add.p0i r4 r4 1
st.p0i r4 r8 (19* 4)
nop


############ multiple tile codes of the same type are reused #############
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r4 r8 (18* 4)
nop.7
mov r10.lo 9
mov r10.hi 0
cmp.eq p0 r4 r10
nop.2
b.p0i FOR_LABEL_i2_outer0_3_264
add.p0i r4 r4 1
st.p0i r4 r8 (18* 4)
nop

return
nop
nop
nop
# 196 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3.asm" 2
# 4 "fused_nn_conv2d_nn_bias_add_multiply_round_right_shift_clip_multiply_round_right_5781753291463665775_3_top.asm" 2
# 65 "lib_bb_gp6.asm" 2
# 1 "fused_lut3_top.asm" 1
LIB_FUSED_LUT3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_lut3_top.asm" 2
# 1 "fused_lut3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_lut3.asm" 2
fused_lut3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x3a
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x3a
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
mov r7.lo 0x8a10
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
fused_lut3_lg0_batch_loop_start:
bl fused_lut3_lg0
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
b.p1i fused_lut3_lg0_batch_loop_end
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
b.p1 fused_lut3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_lut3_lg0_batch_loop_end:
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
mov r7.lo 0xf0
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

# 1 "fused_lut3_lg0.asm" 1
fused_lut3_lg0:
## fused_lut3 insts
##data_segment_idx 0
##eidma_ext_addr_lo 4
##eodma_ext_addr_lo 8
##eidma_ext_addr_hi 12
##eodma_ext_addr_hi 16
##subfunction:luti8_f16_17817730575518296064_3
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
luti8_segment_17817730575518296064_3:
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
bl luti8_f16_17817730575518296064_3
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
b.p0 luti8_segment_17817730575518296064_3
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
bl luti8_f16_17817730575518296064_3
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
bl luti8_f16_last_17817730575518296064_3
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
luti8_f16_17817730575518296064_3:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 394
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_17817730575518296064_seg_3:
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
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_17817730575518296064_seg_3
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
luti8_f16_last_17817730575518296064_3:
mov a0 r0
vldip0.uint8 v0 a0 16 7; vld1.uint8 v1 a0 8 7; mov a10 r1
vldip0.uint8 v2 a0 16 7; vld1.uint8 v3 a0 8 7; mov a1 r2
vldip0.uint8 v4 a0 16 7; vld1.uint8 v5 a0 8 7; mov r6 23
vldip0.uint8 v6 a0 16 7; vld1.uint8 v7 a0 8 7
vldip0.uint8 v8 a0 16 7; vld1.uint8 v9 a0 8 7
nop.4

luti8_f16_last_17817730575518296064_seg_3:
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
vldip0.uint8 v6 a0 8 7; vstip.f16 v26 a1 16 15; b.p0 luti8_f16_last_17817730575518296064_seg_3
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
# 192 "fused_lut3.asm" 2
# 4 "fused_lut3_top.asm" 2
# 66 "lib_bb_gp6.asm" 2
# 1 "fused_multiply3_top.asm" 1
LIB_FUSED_MULTIPLY3_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply3_top.asm" 2
# 1 "fused_multiply3.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply3.asm" 2
fused_multiply3:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x3b
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x3b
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
fused_multiply3_lg0_batch_loop_start:
bl fused_multiply3_lg0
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
b.p1i fused_multiply3_lg0_batch_loop_end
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
b.p1 fused_multiply3_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply3_lg0_batch_loop_end:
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
mov r7.lo 0xf4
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

# 1 "fused_multiply3_lg0.asm" 1
fused_multiply3_lg0:
## fused_multiply3 insts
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
##subfunction:_multiply_tensor_if16_if16_of16_17817730544990124032_3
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
_multiply_segment_17817730544990124032_3:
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
bl _multiply_tensor_if16_if16_of16_17817730544990124032_3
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
b.p0 _multiply_segment_17817730544990124032_3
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
bl _multiply_tensor_if16_if16_of16_17817730544990124032_3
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
bl _multiply_tensor_if16_if16_of16_17817730544990124032_last_3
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
_multiply_tensor_if16_if16_of16_17817730544990124032_3:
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

_multiply_tensor_if16_if16_of16_17817730544990124032_segment_3:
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
vstip.f16 v26 a2 16 15; b.p0 _multiply_tensor_if16_if16_of16_17817730544990124032_segment_3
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
_multiply_tensor_if16_if16_of16_17817730544990124032_last_3:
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

_multiply_tensor_if16_if16_of16_17817730544990124032_last_segment_3:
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
vstip.f16 v26 a2 16 15; b.p0 _multiply_tensor_if16_if16_of16_17817730544990124032_last_segment_3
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
# 196 "fused_multiply3.asm" 2
# 4 "fused_multiply3_top.asm" 2
# 67 "lib_bb_gp6.asm" 2
# 1 "fused_multiply_round_clip_cast_2_top.asm" 1
LIB_FUSED_MULTIPLY_ROUND_CLIP_CAST_2_TOP_MAIN_LABLE :

# 1 "nnp3xx_main.h" 1
# 4 "fused_multiply_round_clip_cast_2_top.asm" 2
# 1 "fused_multiply_round_clip_cast_2.asm" 1
# 1 "nnp3xx_main.h" 1
# 2 "fused_multiply_round_clip_cast_2.asm" 2
fused_multiply_round_clip_cast_2:
mov r4 mbox1.s1
mov r0 mbox1.s0
mov r2 mbox1.s1
nop.4
cmp.ne p0 r4 r2
mov.p0 r0 0
mov mbox5.s0 r0
mov mbox5.s1 r2
mov r2 0x3c
mov mbox5.s3 r2
mov r8.lo (200*16)
mov r8.hi (0x10)
ld r1 r8 (36* 4)
mov r13.lo 0x3c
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
fused_multiply_round_clip_cast_2_lg0_batch_loop_start:
bl fused_multiply_round_clip_cast_2_lg0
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
b.p1i fused_multiply_round_clip_cast_2_lg0_batch_loop_end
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
b.p1 fused_multiply_round_clip_cast_2_lg0_batch_loop_start
add r3 r3 4
addc r15 r15 0
nop
fused_multiply_round_clip_cast_2_lg0_batch_loop_end:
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
mov r7.lo 0xf8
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

# 1 "fused_multiply_round_clip_cast_2_lg0.asm" 1
fused_multiply_round_clip_cast_2_lg0:
## fused_multiply_round_clip_cast_2 insts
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
##subfunction:_multiply_constant_clip_0_if16_if16_oint8_17817730571733178368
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
_multiply_segment_17817730571733178368:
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
vmov v14.e0 0x402a
vmov v30.e0 0xd800
vmov v30.e1 0x57f0
bl _multiply_constant_clip_0_if16_if16_oint8_17817730571733178368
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
b.p0 _multiply_segment_17817730571733178368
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
vmov v14.e0 0x402a
vmov v30.e0 0xd800
vmov v30.e1 0x57f0
bl _multiply_constant_clip_0_if16_if16_oint8_17817730571733178368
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
vmov v14.e0 0x402a
vmov v30.e0 0xd800
vmov v30.e1 0x57f0
bl _multiply_constant_clip_0_if16_if16_oint8_17817730571733178368_last
nop
nop
nop

cu.ub.eodma

eodma.ub.cu
## cu.wo.eodma
nop

return
nop
nop
nop

##input addr in r0, output addr in r2, constanst in v14.e0, clip_min/clip_max in v30
_multiply_constant_clip_0_if16_if16_oint8_17817730571733178368:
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

_multiply_constant_clip_0_if16_if16_oint8_17817730571733178368_segment:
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
vstip.int8 v26 a2 8 7; b.p0 _multiply_constant_clip_0_if16_if16_oint8_17817730571733178368_segment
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
_multiply_constant_clip_0_if16_if16_oint8_17817730571733178368_last:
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

_multiply_constant_clip_0_if16_if16_oint8_17817730571733178368_last_segment:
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
vstip.int8 v26 a2 8 7; b.p0 _multiply_constant_clip_0_if16_if16_oint8_17817730571733178368_last_segment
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
# 168 "fused_multiply_round_clip_cast_2.asm" 2
# 4 "fused_multiply_round_clip_cast_2_top.asm" 2
# 67 "lib_bb_gp6.asm" 2
