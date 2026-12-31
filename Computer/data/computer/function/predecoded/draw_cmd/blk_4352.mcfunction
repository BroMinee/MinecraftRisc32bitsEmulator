# 2 instructions, from pc 4352 to 4356
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x16, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# bge x20, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 4360
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 4368
return 1
