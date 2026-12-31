# 2 instructions, from pc 4352 to 4356
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x16, x0, 1
data modify storage computer:cpu x16 set value 1
# bge x20, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 4360
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 4368
return 1
