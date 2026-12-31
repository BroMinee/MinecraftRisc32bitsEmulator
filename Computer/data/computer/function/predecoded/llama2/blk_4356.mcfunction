# 3 instructions, from pc 4356 to 4364
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f15, 1744(x15)
data modify storage computer:cpu pc set value 4360
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1744
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f10, f10, f15
data modify storage computer:cpu pc set value 4364
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
data modify storage computer:cpu pc set value 4368
return 1
