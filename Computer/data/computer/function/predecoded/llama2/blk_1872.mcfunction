# 2 instructions, from pc 1872 to 1876
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fmv.w.x f8, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# bge x0, x8, 40
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 1880
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1916
return 1
