# 2 instructions, from pc 1668 to 1672
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# feq.s x29, f14, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/feq.s
data modify storage computer:cpu x29 set from storage computer:alu result
# bne x29, x0, 2480
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1676
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4152
return 1
