# 2 instructions, from pc 308 to 312
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x8, x8, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# bne x8, x0, -296
execute store result score _rs1 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 316
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 16
return 1
