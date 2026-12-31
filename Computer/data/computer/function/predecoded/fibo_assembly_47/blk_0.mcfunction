# 7 instructions, from pc 0 to 24
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x2, x0, 0
data modify storage computer:cpu x2 set value 0
# addi x3, x0, 1
data modify storage computer:cpu x3 set value 1
# addi x5, x0, 0
data modify storage computer:cpu x5 set value 0
# addi x6, x0, 1
data modify storage computer:cpu x6 set value 1
# lw x7, 116(x0)
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu _mem_addr set value 116
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x8, x0, 1
data modify storage computer:cpu x8 set value 1
# beq x7, x2, 32
execute store result score _rs1 alu run data get storage computer:cpu x7
execute store result score _rs2 alu run data get storage computer:cpu x2
data modify storage computer:cpu pc set value 28
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 56
return 1
