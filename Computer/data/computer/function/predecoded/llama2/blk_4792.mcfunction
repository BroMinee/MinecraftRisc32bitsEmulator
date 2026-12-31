# 3 instructions, from pc 4792 to 4800
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fsgnj.s f15, f13, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# sub x13, x0, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sub
data modify storage computer:cpu x13 set from storage computer:alu result
# beq x14, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4804
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4824
return 1
