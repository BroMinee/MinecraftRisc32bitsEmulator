# 5 instructions, from pc 4064 to 4080
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# sltiu x14, x20, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
# sltiu x15, x19, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x15 set from storage computer:alu result
# and x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/and
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x14, x18, 1
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":1073741824},"right":2},-2147483648]}]}
# bne x15, x0, 108
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4084
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4188
return 1
