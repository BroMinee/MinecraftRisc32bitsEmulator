# 4 instructions, from pc 5432 to 5444
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x11, 8192
data modify storage computer:cpu x11 set value 8192
# flw f14, 1736(x11)
data modify storage computer:cpu pc set value 5436
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 1736
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# feq.s x15, f10, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/feq.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 184
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5448
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5628
return 1
