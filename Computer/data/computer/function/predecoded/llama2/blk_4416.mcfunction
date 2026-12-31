# 5 instructions, from pc 4416 to 4432
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1756(x15)
data modify storage computer:cpu pc set value 4420
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1756
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fsgnj.s f15, f10, f10
data modify storage computer:cpu pc set value 4424
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x15, f14, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 332
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4436
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4764
return 1
