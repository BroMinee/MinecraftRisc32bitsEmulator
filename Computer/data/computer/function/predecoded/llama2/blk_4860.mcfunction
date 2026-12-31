# 4 instructions, from pc 4860 to 4872
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# flw f15, 1820(x14)
data modify storage computer:cpu pc set value 4864
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 1820
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x14, f15, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 216
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4876
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5088
return 1
