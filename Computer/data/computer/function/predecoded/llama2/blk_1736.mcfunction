# 2 instructions, from pc 1736 to 1740
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lw x17, 152(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 152
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# lw x14, 244(x2)
data modify storage computer:cpu pc set value 1740
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 244
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1744
return 1
