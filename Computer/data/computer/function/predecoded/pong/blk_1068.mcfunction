# 4 instructions, from pc 1068 to 1080
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# srli x15, x15, 1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},"right":2},-1073741824]}]}
# slti x14, x11, 56
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 56
function computer:instruction/slti
data modify storage computer:cpu x14 set from storage computer:alu result
# and x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/and
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 580
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1084
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1660
return 1
