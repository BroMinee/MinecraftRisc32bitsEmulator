# 3 instructions, from pc 720 to 728
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x9, 884(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 884
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# lw x19, 876(x2)
data modify storage computer:cpu pc set value 724
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 876
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# lw x21, 868(x2)
data modify storage computer:cpu pc set value 728
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 868
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 732
return 1
