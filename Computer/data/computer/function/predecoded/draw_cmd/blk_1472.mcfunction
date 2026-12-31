# 5 instructions, from pc 1472 to 1488
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# xori x13, x5, -1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:sub","left":-1,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"}}
# srai x13, x13, 31
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},"right":2}
# and x5, x5, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
data modify storage computer:cpu x5 set compute default integer computer:alu/and_regs
# addi x23, x28, 0
data modify storage computer:cpu x23 set from storage computer:cpu x28
# blt x28, x6, 852
execute store result score _rs1 alu run data get storage computer:cpu x28
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 1492
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2340
return 1
