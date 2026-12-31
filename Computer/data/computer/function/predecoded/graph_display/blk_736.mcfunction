# 2 instructions, from pc 736 to 740
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x29, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# bltu x16, x29, 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/bltu
data modify storage computer:cpu pc set value 744
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 928
return 1
