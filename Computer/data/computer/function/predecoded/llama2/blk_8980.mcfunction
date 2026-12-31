# 2 instructions, from pc 8980 to 8984
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x18, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# bltu x18, x19, -44
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bltu
data modify storage computer:cpu pc set value 8988
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8940
return 1
