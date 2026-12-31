# 2 instructions, from pc 1852 to 1856
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# or x15, x15, x18
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
# blt x15, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1860
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 1864
return 1
