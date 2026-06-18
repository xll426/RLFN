#define NNP_CLK_EN                     ccm.s14
#define PE_CLK_EN                      ccm.s15
#define PE64_CLK_EN                    ccm.s16

#define NNP_TASK_STATUS                mbox0.s23
#define NNP_TASK_STATUS_MASK           mbox0.s25
#define NNP_TASK_MODE                  mbox0.s13
#define NNP_TASK_DONE                  mbox0.s15
#define NNP_TASK_RD_FINISH             mbox0.s16
#define NNP_SINT_STATUS                mbox0.s4
#define NNP_INPUT_QUEUE_TASK_NUM_SUB   mbox0.s27
#define CU_EXT_ADDR_HI                 mbox0.s28

#define PDMA_EXT_ADDR                  pdma.s0
#define PDMA_START_LINE                pdma.s1
#define PDMA_TRAN_LEN                  pdma.s2
#define PDMA_DES_SEL                   pdma.s3
#define PDMA_UB_CU                     pdma.s5
#define PDMA_QOS                       pdma.s6
#define PDMA_START                     pdma.s7
#define PDMA_EXT_ADDR_HI               pdma.s8

#define MRAM_QUEUE0_START_ADDR         mbox2.s0
#define MRAM_QUEUE0_START_ADDR_HI      mbox2.s1
#define MRAM_QUEUE1_START_ADDR         mbox2.s2
#define MRAM_QUEUE1_START_ADDR_HI      mbox2.s3
#define MRAM_QUEUE2_START_ADDR         mbox2.s4
#define MRAM_QUEUE2_START_ADDR_HI      mbox2.s5
#define MRAM_QUEUE3_START_ADDR         mbox2.s6
#define MRAM_QUEUE3_START_ADDR_HI      mbox2.s7
#define MRAM_QUEUE4_START_ADDR         mbox2.s8
#define MRAM_QUEUE4_START_ADDR_HI      mbox2.s9
#define MRAM_QUEUE5_START_ADDR         mbox2.s10
#define MRAM_QUEUE5_START_ADDR_HI      mbox2.s11
#define MRAM_TASK_PRIORITY_ADDR        mbox2.s12
#define MRAM_PM_START_LINE_ADDR        mbox2.s13
#define MRAM_UPDATE_CONFIG_REG         mbox2.s14
#define MRAM_INPUT_QUEUE0_DESCRIPTOR_ID           mbox2.s15
#define MRAM_INPUT_QUEUE1_DESCRIPTOR_ID           mbox2.s16
#define MRAM_INPUT_QUEUE2_DESCRIPTOR_ID           mbox2.s17
#define MRAM_INPUT_QUEUE3_DESCRIPTOR_ID           mbox2.s18
#define MRAM_INPUT_QUEUE4_DESCRIPTOR_ID           mbox2.s19
#define MRAM_INPUT_QUEUE5_DESCRIPTOR_ID           mbox2.s20
#define MRAM_CURRENT_DESCRIPTOR_ID     mbox2.s21
#define MRAM_SUB_TASK_CNT              mbox2.s22
#define MRAM_INPUT_QUEUE0_ADDR         mbox2.s23
#define MRAM_INPUT_QUEUE0_ADDR_HI      mbox2.s24
#define MRAM_INPUT_QUEUE1_ADDR         mbox2.s25
#define MRAM_INPUT_QUEUE1_ADDR_HI      mbox2.s26
#define MRAM_INPUT_QUEUE2_ADDR         mbox2.s27
#define MRAM_INPUT_QUEUE2_ADDR_HI      mbox2.s28
#define MRAM_INPUT_QUEUE3_ADDR         mbox2.s29
#define MRAM_INPUT_QUEUE3_ADDR_HI      mbox2.s30
#define MRAM_INPUT_QUEUE4_ADDR         mbox2.s31
#define MRAM_INPUT_QUEUE4_ADDR_HI      mbox3.s0
#define MRAM_INPUT_QUEUE5_ADDR         mbox3.s1
#define MRAM_INPUT_QUEUE5_ADDR_HI      mbox3.s2
#define MRAM_ASM_ERROR_ID              mbox3.s3
#define MRAM_TASK_COMMON_INFO0         mbox3.s4
#define MRAM_TASK_COMMON_INFO1         mbox3.s5
#define MRAM_TASK_COMMON_INFO2         mbox3.s6
#define MRAM_TASK_COMMON_INFO3         mbox3.s7

#define CM_BASE_ADDR_LO                0x0
#define CM_BASE_ADDR_HI                0x10
#define QUEUE0_CM_BASE                 (4*16)
#define QUEUE1_CM_BASE                 (QUEUE0_CM_BASE + 21*16)
#define QUEUE2_CM_BASE                 (QUEUE1_CM_BASE + 21*16)
#define QUEUE3_CM_BASE                 (QUEUE2_CM_BASE + 21*16)
#define QUEUE4_CM_BASE                 (QUEUE3_CM_BASE + 21*16)
#define QUEUE5_CM_BASE                 (QUEUE4_CM_BASE + 21*16)

#define CM_DESCRIPTOR_ID_OFFSET        (0 * 4)
#define CM_TASK_NUM_OFFSET             (1 * 4)
#define CM_THE_SAME_MODEL_EN_OFFSET    (2 * 4)
#define CM_ADDR_MODE_OFFSET            (2 * 4)
#define CM_DATA_IN_ADDR0_OFFSET        (3 * 4)
#define CM_DATA_IN_ADDR0_HI_OFFSET     (4 * 4)
#define CM_DATA_IN_ADDR_INCREMENT      (5 * 4)
#define CM_DATA_IN_BUF_NUM_OFFSET      (6 * 4)
#define CM_DATA_OUT_ADDR0_OFFSET       (7 * 4)
#define CM_DATA_OUT_ADDR0_HI_OFFSET    (8 * 4)
#define CM_DATA_OUT_ADDR_INCREMENT     (9 * 4)
#define CM_DATA_OUT_BUF_NUM_OFFSET     (10* 4)
#define CM_WEIGHT_IN_ADDR_OFFSET       (11* 4)
#define CM_WEIGHT_IN_ADDR_HI_OFFSET    (12* 4)
#define CM_NNP_CODE_SOC_ADDR           (13* 4)
#define CM_NNP_CODE_SOC_ADDR_HI        (14* 4)
#define CM_NNP_CODE_TRAN_LENS          (15* 4)
#define CM_RD_FINISH_NUM_OFFSET        (16* 4)
#define CM_TASK_DONE_NUM_OFFSET        (17* 4)
#define CM_CORE0_INT_NUM_OFFSET        (18* 4)
#define CM_CORE1_INT_NUM_OFFSET        (19* 4)
#define CM_CORE2_INT_NUM_OFFSET        (20* 4)
#define CM_EIDMA_BUS_CTRL_OFFSET       (21* 4)
#define CM_EODMA_BUS_CTRL_OFFSET       (22* 4)
#define CM_EWDMA_BUS_CTRL_OFFSET       (23* 4)
#define CM_EBDMA_BUS_CTRL_OFFSET       (24* 4)
#define CM_PDMA_BUS_CTRL_OFFSET        (25* 4)
#define CM_DATA_MID_ADDR0_OFFSET       (26* 4)
#define CM_DATA_MID_ADDR0_HI_OFFSET    (27* 4)
#define CM_TASK_COMMON_INFO0_OFFSET    (28* 4)
#define CM_TASK_COMMON_INFO1_OFFSET    (29* 4)
#define CM_TASK_COMMON_INFO2_OFFSET    (30* 4)
#define CM_TASK_COMMON_INFO3_OFFSET    (31* 4)
#define CM_TASK_WRAP_EN_OFFSET         (32* 4)
#define CM_BATCH_EN_OFFSET             (2 * 4)
#define CM_BATCH_NUM0_OFFSET           (33* 4)
#define CM_PAD_EN_OFFSET               (2 * 4)
#define CM_PAD_INFO_ADDR_OFFSET        (34* 4)
#define CM_PAD_INFO_ADDR_HI_OFFSET     (35* 4)
#define CM_LG_CU_WO_EVENT_EN_OFFSET    (36* 4)
#define CM_CYC_STAT_EN_OFFSET          (36* 4)
#define CM_LG_CYC_CNT_ADDR_LO_OFFSET   (37* 4)
#define CM_LG_CYC_CNT_ADDR_HI_OFFSET   (38* 4)

#define NNP_DESCRIPTOR_128BIT_LEN      15
#define NNP_DESCRIPTOR_CM_8LEN         (NNP_DESCRIPTOR_128BIT_LEN * 16)
#define CM_QUEUE_SELF_BASE_OFFSET      ((NNP_DESCRIPTOR_128BIT_LEN) * 4 * 4)
#define CM_QUEUE_PDMA_EN_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 0  * 4)
#define CM_TASK_CNT_OFFSET             (CM_QUEUE_SELF_BASE_OFFSET + 1  * 4)
#define CM_DATA_IN_BUF_CNT_OFFSET      (CM_QUEUE_SELF_BASE_OFFSET + 2  * 4)
#define CM_DATA_OUT_BUF_CNT_OFFSET     (CM_QUEUE_SELF_BASE_OFFSET + 3  * 4)
#define CM_DATA_IN_ADDR_OFFSET         (CM_QUEUE_SELF_BASE_OFFSET + 4  * 4)
#define CM_DATA_IN_ADDR_HI_OFFSET      (CM_QUEUE_SELF_BASE_OFFSET + 5  * 4)
#define CM_DATA_OUT_ADDR_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 6  * 4)
#define CM_DATA_OUT_ADDR_HI_OFFSET     (CM_QUEUE_SELF_BASE_OFFSET + 7  * 4)
#define CM_RD_FINISH_CNT_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 8  * 4)
#define CM_TASK_DONE_CNT_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 9  * 4)
#define CM_CORE0_INT_CNT_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 10 * 4)
#define CM_CORE1_INT_CNT_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 11 * 4)
#define CM_CORE2_INT_CNT_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 12 * 4)
#define CM_BATCH_NUM_OFFSET            (CM_QUEUE_SELF_BASE_OFFSET + 13 * 4)
#define CM_DESCRIPTOR_EXT_ADDR_OFFSET  (CM_QUEUE_SELF_BASE_OFFSET + 14 * 4)
#define CM_DESCRIPTOR_EXT_ADDR_HI_OFFSET  (CM_QUEUE_SELF_BASE_OFFSET + 15 * 4)
#define CM_DATA_MID_ADDR_OFFSET        (CM_QUEUE_SELF_BASE_OFFSET + 16 * 4)
#define CM_DATA_MID_ADDR_HI_OFFSET     (CM_QUEUE_SELF_BASE_OFFSET + 17 * 4)
#define CM_DATA_IN_ADDR_PTR_OFFSET     (CM_QUEUE_SELF_BASE_OFFSET + 18 * 4)
#define CM_DATA_IN_ADDR_PTR_HI_OFFSET  (CM_QUEUE_SELF_BASE_OFFSET + 19 * 4)
#define CM_DATA_OUT_ADDR_PTR_OFFSET    (CM_QUEUE_SELF_BASE_OFFSET + 20 * 4)
#define CM_DATA_OUT_ADDR_PTR_HI_OFFSET (CM_QUEUE_SELF_BASE_OFFSET + 21 * 4)

#define CM_QUEUE_EXE_ID                 (0)
#define CM_QUEUE_CM_ADDR                (4 )
#define CM_QUEUE_ID_KEEP                (8 )
#define CM_QUEUE_TYPE_DIFF              (12)
#define CM_QUEUE_EXE_NNP_HEX_ADDR       (16)
#define CM_QUEUE_EXE_NNP_HEX_ADDR_HI    (20)
#define CM_QUEUE_EXE_WEIGHT_ADDR        (24)
#define CM_QUEUE_EXE_WEIGHT_ADDR_HI     (28)
#define CM_QUEUE_EXE_WEIGHT_ADDR_CMP_EN (32)

#define HEAP_CM_BASE_HIGH               (0x10)
#define HEAP_CM_BASE_LOW                (200*16)
#define EIDMA_ADDR_INST_LO32_OFFT       (0 * 4)
#define EIDMA_ADDR_INST_HI32_OFFT0      (1 * 4)
#define EIDMA_ADDR_INST_HI32_OFFT1      (2 * 4)
#define EODMA_ADDR_INST_LO32_OFFT       (3 * 4)
#define EODMA_ADDR_INST_HI32_OFFT       (4 * 4)
#define EODMA_ADDR_INST_HI32_OFFT1      (5 * 4)
#define EWDMA_ADDR_INST_LO32_OFFT       (6 * 4)
#define EWDMA_ADDR_INST_HI32_OFFT       (7 * 4)
#define EWDMA_ADDR_INST_HI32_OFFT1      (8 * 4)
#define EBDMA_ADDR_INST_LO32_OFFT       (9 * 4)
#define EBDMA_ADDR_INST_HI32_OFFT       (10* 4)
#define EBDMA_ADDR_INST_HI32_OFFT1      (11* 4)
#define MODEL_HEX_L2LD_CNT_OFFT         (12* 4)
#define MODEL_HEX_L2LD_SRC_ADDR_OFFT    (13* 4)
#define MODEL_HEX_L2LD_SRC_ADDR_HI_OFFT (14* 4)
#define BATCH_CNT_OFFT                  (15* 4)
#define MID_PTR_NXT_OFFT                (16* 4)
#define MID_PTR_NXT_HI_OFFT             (17* 4)
#define TILE_OFFT0                      (18* 4)
#define TILE_OFFT1                      (19* 4)
#define TILE_OFFT2                      (20* 4)
#define TILE_OFFT3                      (21* 4)
#define TILE_OFFT4                      (22* 4)
#define TILE_OFFT5                      (23* 4)
#define TILE_OFFT6                      (39* 4)
#define EIDMA_SRC_DATA_IN_ADDR_PTR_INCR_OFFT                      (24* 4)
#define EIDMA_SRC_DATA_OUT_ADDR_PTR_INCR_OFFT                     (25* 4)
#define DATA_IN_ADDR_PTR_INCR_OFFT                                (26* 4)
#define EIDMA_SRC1_DATA_IN_ADDR_PTR_INCR_OFFT                     (27* 4)
#define EIDMA_SRC1_DATA_OUT_ADDR_PTR_INCR_OFFT                    (28* 4)
#define EODMA_DES_DATA_OUT_ADDR_PTR_INCR_OFFT                     (29* 4)
#define DATA_OUT_ADDR_PTR_INCR_OFFT                               (30* 4)
#define EWDMA_EXT_ADDR_INCR_OFFT                                  (31* 4)
#define PDMA_EXT_ADDR_BACK_OFFT                                   (32* 4)
#define PDMA_EXT_ADDR_HI_BACK_OFFT                                (33* 4)
#define EXTRA_MID_ADDR_OFFT             (34* 4)
#define EXTRA_MID_ADDR_HI_OFFT          (35* 4)
#define R1_BACK                         (36* 4)
#define R15_BACK                        (37* 4)
//#define PAD_CONST                       (38* 4)
//#define PAD_TOP_BOTTOM_EN               (38* 4)
//#define PAD_TOP                         (40* 4)
//#define PAD_BOTTOM                      (41* 4)
//#define PAD_RIGHT                       (42* 4)
//#define PAD_LEFT                        (43* 4)
#define LG_CYC_CNT_ADDR_LO_BACK         (44* 4)
#define LG_CYC_CNT_ADDR_HI_BACK         (45* 4)

#define TENSOR_ADDR_CM_BASE_HIGH        (0x10)
#define TENSOR_ADDR_CM_BASE_LOW         (300*16)

#define EIDMA_PT_INFO_INST_HEAD         0x0863
#define EODMA_PT_INFO_INST_HEAD         0x08a3
#define EWDMA_PT_INFO_INST_HEAD         0x08d7
#define EBDMA_PT_INFO_INST_HEAD         0x1017
#define EIDMA_EXT_ADDR_INST_HEAD        0x084b
#define EIDMA_EXT_ADDR_HI_INST_HEAD     0x284b
#define EODMA_EXT_ADDR_INST_HEAD        0x088b
#define EODMA_EXT_ADDR_HI_INST_HEAD     0x288b
#define EWDMA_EXT_ADDR_INST_HEAD        0x08c3
#define EWDMA_EXT_ADDR_HI_INST_HEAD     0x28c3
#define EBDMA_EXT_ADDR_INST_HEAD        0x1003
#define EBDMA_EXT_ADDR_HI_INST_HEAD     0x3003
#define NU_INST_HEAD_BIT_NUM            13
#define EWDMA_BASE_ADDR_INST_HEAD_LO       0x08c3
#define EWDMA_BASE_ADDR_INST_HEAD_HI       0x4000
#define EBDMA_BASE_ADDR_INST_HEAD_LO       0x1003
#define EBDMA_BASE_ADDR_INST_HEAD_HI       0x4000
#define EWDMA_BASE_ADDR_HI_INST_HEAD_LO    0x28c3
#define EBDMA_BASE_ADDR_HI_INST_HEAD_LO    0x3003

#define QUEUE_ID_ERROR                  0x1230
#define WEIGHT_HEX_ERROR                0x1234
#define PADDING_ERROR                   0x1238
