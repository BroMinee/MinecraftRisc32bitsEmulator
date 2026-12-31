# 3 instructions, from pc 5464 to 5472
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x15, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# bgeu x13, x14, 588
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5476
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 6060
return 1
