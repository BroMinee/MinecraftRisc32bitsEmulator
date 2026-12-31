# 2 instructions, from pc 1196 to 1200
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sub x19, x22, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/sub
data modify storage computer:cpu x19 set from storage computer:alu result
# bne x15, x0, 2656
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1204
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3856
return 1
