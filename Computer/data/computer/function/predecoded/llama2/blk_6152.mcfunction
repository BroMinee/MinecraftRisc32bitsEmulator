# 4 instructions, from pc 6152 to 6164
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1748(x15)
data modify storage computer:cpu pc set value 6156
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1748
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# jal x0, -444
data modify storage computer:cpu pc set value 5720
return 1
