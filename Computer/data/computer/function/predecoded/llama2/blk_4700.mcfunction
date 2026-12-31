# 2 instructions, from pc 4700 to 4704
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fsgnj.s f12, f15, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fsgnj.s
data modify storage computer:cpu f12 set from storage computer:alu result
# bne x13, x15, -28
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4708
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4676
return 1
