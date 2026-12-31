# 5 instructions, from pc 404 to 420
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x13, 0(x8)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x8
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lw x12, 32(x8)
data modify storage computer:cpu pc set value 408
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x11, 4(x8)
data modify storage computer:cpu pc set value 412
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x10, 36(x8)
data modify storage computer:cpu pc set value 416
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 36
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 3504
data modify storage computer:cpu x1 set value 424
data modify storage computer:cpu pc set value 3924
return 1
