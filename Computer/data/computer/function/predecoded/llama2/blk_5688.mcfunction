# 6 instructions, from pc 5688 to 5708
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f15, 1764(x15)
data modify storage computer:cpu pc set value 5692
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1764
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmv.w.x f14, x0
data modify storage computer:cpu pc set value 5696
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f15, f11, f15
data modify storage computer:cpu pc set value 5700
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x15, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 444
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5712
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6152
return 1
