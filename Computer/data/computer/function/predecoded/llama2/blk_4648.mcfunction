# 4 instructions, from pc 4648 to 4660
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x0, 1
data modify storage computer:cpu x15 set value 1
# flw f12, 0(x10)
data modify storage computer:cpu pc set value 4652
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# addi x12, x0, 4
data modify storage computer:cpu x12 set value 4
# beq x11, x15, 48
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4664
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4708
return 1
