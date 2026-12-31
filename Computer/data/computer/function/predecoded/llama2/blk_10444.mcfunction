# 2 instructions, from pc 10444 to 10448
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# mul x12, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mul
data modify storage computer:cpu x12 set from storage computer:alu result
# beq x12, x0, 76
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 10452
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10524
return 1
