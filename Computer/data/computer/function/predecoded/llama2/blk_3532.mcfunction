# 4 instructions, from pc 3532 to 3544
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x10, 216(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 216
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x26, 208(x2)
data modify storage computer:cpu pc set value 3536
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 208
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
# lw x13, 8(x2)
data modify storage computer:cpu pc set value 3540
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# blt x0, x22, -1044
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 3548
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2500
return 1
