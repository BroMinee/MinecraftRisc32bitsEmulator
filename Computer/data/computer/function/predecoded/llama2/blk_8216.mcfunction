# 2 instructions, from pc 8216 to 8220
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sub x21, x21, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
data modify storage computer:cpu x21 set from storage computer:alu result
# beq x27, x0, 468
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 8224
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8688
return 1
