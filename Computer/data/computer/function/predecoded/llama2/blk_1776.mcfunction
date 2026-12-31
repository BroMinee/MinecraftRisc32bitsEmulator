# 3 instructions, from pc 1776 to 1784
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f14, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f15, 0(x12)
data modify storage computer:cpu pc set value 1780
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bge x13, x23, -64
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 1788
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1720
return 1
