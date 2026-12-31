# 2 instructions, from pc 3104 to 3108
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lw x11, 148(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 148
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# bge x0, x11, 1024
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 3112
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4132
return 1
