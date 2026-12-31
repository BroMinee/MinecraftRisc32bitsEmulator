# 6 instructions, from pc 9400 to 9420
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# add x13, x11, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x13, 0(x13)
data modify storage computer:cpu pc set value 9404
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# add x14, x10, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x15, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 6
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x13, 0(x14)
data modify storage computer:cpu pc set value 9416
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:9420,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:9420,rest:1}
# bgeu x15, x12, 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 9424
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9472
return 1
