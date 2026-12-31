# 3 instructions, from pc 6100 to 6108
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# srai x15, x15, 1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":2}
# fmul.s f10, f10, f15
data modify storage computer:cpu pc set value 6104
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# beq x15, x0, -480
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6112
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5628
return 1
