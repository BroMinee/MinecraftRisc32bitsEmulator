# 9 instructions, from pc 8468 to 8500
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# add x11, x31, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# add x14, x26, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# add x15, x25, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# lbu x12, 0(x14)
data modify storage computer:cpu pc set value 8480
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lbu x13, 0(x15)
data modify storage computer:cpu pc set value 8484
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# sb x12, 0(x15)
data modify storage computer:cpu pc set value 8488
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:8492,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:8492,rest:3}
# sb x13, 0(x14)
data modify storage computer:cpu pc set value 8492
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:8496,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:8496,rest:2}
# addi x15, x11, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bgeu x15, x27, 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 8504
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8688
return 1
