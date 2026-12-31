# 5 instructions, from pc 1360 to 1376
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# xori x11, x27, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value -1
function computer:instruction/xori
data modify storage computer:cpu x11 set from storage computer:alu result
# srai x11, x11, 31
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":1073741824},"right":2}
# and x27, x27, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/and
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x11, x24, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# bge x24, x25, 8
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 1380
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1384
return 1
