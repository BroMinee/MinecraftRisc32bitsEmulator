# 5 instructions, from pc 264 to 280
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x13, 24(x8)
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lw x12, 56(x8)
data modify storage computer:cpu pc set value 268
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 56
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x11, 20(x8)
data modify storage computer:cpu pc set value 272
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x10, 52(x8)
data modify storage computer:cpu pc set value 276
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 52
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 3968
data modify storage computer:cpu x1 set value 284
data modify storage computer:cpu pc set value 4248
return 1
