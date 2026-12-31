# 2 instructions, from pc 1444 to 1448
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flt.s x29, f10, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1452
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1464
return 1
