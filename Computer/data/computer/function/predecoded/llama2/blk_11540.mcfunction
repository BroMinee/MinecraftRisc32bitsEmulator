# 2 instructions, from pc 11540 to 11544
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x19, x8, 0
data modify storage computer:cpu x19 set from storage computer:cpu x8
# bltu x18, x19, -104
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bltu
data modify storage computer:cpu pc set value 11548
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11440
return 1
