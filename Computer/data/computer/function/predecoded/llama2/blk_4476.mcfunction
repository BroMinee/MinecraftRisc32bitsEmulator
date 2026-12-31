# 2 instructions, from pc 4476 to 4480
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f13, 1744(x15)
data modify storage computer:cpu pc set value 4480
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1744
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 4484
return 1
