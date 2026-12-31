# 2 instructions, from pc 1844 to 1848
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sub x15, x0, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/sub
data modify storage computer:cpu x15 set from storage computer:alu result
# bge x0, x26, 532
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x26
data modify storage computer:cpu pc set value 1852
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2380
return 1
