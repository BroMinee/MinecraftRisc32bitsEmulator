# 2 instructions, from pc 1692 to 1696
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flt.s x31, f29, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x31 set from storage computer:alu result
# beq x31, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1700
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1712
return 1
