# 2 instructions, from pc 5164 to 5168
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flw f15, 1812(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1812
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fsub.s f10, f10, f15
data modify storage computer:cpu pc set value 5168
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 5172
return 1
