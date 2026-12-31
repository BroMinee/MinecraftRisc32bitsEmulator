# 2 instructions, from pc 7752 to 7756
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bgeu x15, x10, 128
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 7760
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7884
return 1
