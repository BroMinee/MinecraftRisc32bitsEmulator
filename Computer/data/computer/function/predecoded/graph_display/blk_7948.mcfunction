# 3 instructions, from pc 7948 to 7956
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# srli x14, x13, 4
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":16},"right":268435456}
# addi x12, x15, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# beq x14, x0, 984
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 7960
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8940
return 1
