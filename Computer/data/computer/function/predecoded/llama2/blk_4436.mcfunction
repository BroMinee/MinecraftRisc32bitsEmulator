# 5 instructions, from pc 4436 to 4452
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1760(x15)
data modify storage computer:cpu pc set value 4440
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1760
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmv.w.x f10, x0
data modify storage computer:cpu pc set value 4444
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# flt.s x15, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 320
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4456
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4772
return 1
