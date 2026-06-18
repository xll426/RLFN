#include "nnp3xx_main.h"

bl NNP3xx_INIT_TASK_LABEL
nop
nop
nop

bl NNP3xx_RUN_TASK_LABEL
nop
nop
nop

halt
nop


#include "nnp3xx_init_task.asm"
#include "update_mailbox_config_reg.asm"
#include "nnp3xx_run_task.asm"
#include "get_queue_id.asm"
#include "get_model_entry.asm"
#include "irq_task_status.asm"
#include "update_task_id_mailbox.asm"
#include "get_descriptor_cm_addr.asm"
#include "get_descriptor_ext_addr.asm"
#include "update_data_addr.asm"




















