# 2 instructions, from pc 1280 to 1284
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lh x15, -1084(x20)
data modify storage computer:alu a set from storage computer:cpu x20
data modify storage computer:alu b set value -1084
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# blt x15, x8, -564
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 1288
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 720
return 1
