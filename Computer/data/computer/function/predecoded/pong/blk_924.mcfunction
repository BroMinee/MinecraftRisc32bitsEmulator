# 5 instructions, from pc 924 to 940
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x14, x10, -2
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value -2
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sltiu x14, x14, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
# srli x11, x13, 31
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},"right":2},"right":2}
# and x14, x14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/and
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, 580
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 944
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1520
return 1
