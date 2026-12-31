# 2 instructions, from pc 4092 to 4096
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fcvt.s.w f8, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f8 set from storage computer:alu result
# blt x0, x27, -1096
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 4100
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3000
return 1
