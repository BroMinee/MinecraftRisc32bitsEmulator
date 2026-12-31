# 3 instructions, from pc 3020 to 3028
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f31, 1408(x24)
data modify storage computer:alu a set from storage computer:cpu x24
data modify storage computer:alu b set value 1408
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# flw f30, 1428(x30)
data modify storage computer:cpu pc set value 3024
data modify storage computer:alu a set from storage computer:cpu x30
data modify storage computer:alu b set value 1428
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# lui x27, 8192
data modify storage computer:cpu x27 set value 8192
data modify storage computer:cpu pc set value 3032
return 1
