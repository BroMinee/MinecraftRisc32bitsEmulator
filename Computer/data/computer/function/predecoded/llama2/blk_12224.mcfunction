# 2 instructions, from pc 12224 to 12228
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x15, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 12232
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 12252
return 1
