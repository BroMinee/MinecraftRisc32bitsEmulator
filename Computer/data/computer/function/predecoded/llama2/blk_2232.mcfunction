# 7 instructions, from pc 2232 to 2256
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x27, 92(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 92
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# lw x18, 88(x2)
data modify storage computer:cpu pc set value 2236
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 88
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x18 set from storage computer:alu result
# lw x22, 96(x2)
data modify storage computer:cpu pc set value 2240
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 96
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# lw x19, 100(x2)
data modify storage computer:cpu pc set value 2244
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 100
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# lw x24, 104(x2)
data modify storage computer:cpu pc set value 2248
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 104
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
# lw x13, 108(x2)
data modify storage computer:cpu pc set value 2252
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 108
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# bge x0, x27, 1260
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 2260
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3516
return 1
