# 3 instructions, from pc 2584 to 2592
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x17, 220(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 220
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# add x29, x13, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/add
data modify storage computer:cpu x29 set from storage computer:alu result
# bge x0, x27, 896
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 2596
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3488
return 1
