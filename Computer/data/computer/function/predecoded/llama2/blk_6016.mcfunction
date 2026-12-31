# 3 instructions, from pc 6016 to 6024
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f14, 1736(x11)
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 1736
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x15, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, -492
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6028
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5532
return 1
