# 3 instructions, from pc 3424 to 3432
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x13, x14, -65
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value -65
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# andi x13, x13, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
# bltu x12, x13, 452
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bltu
data modify storage computer:cpu pc set value 3436
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 3884
return 1
