# 2 instructions, from pc 3824 to 3828
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x14, 1(x11)
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, 56
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3832
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3884
return 1
