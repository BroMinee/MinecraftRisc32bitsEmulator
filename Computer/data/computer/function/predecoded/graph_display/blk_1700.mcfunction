# 3 instructions, from pc 1700 to 1708
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f29, 1404(x8)
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 1404
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# flt.s x31, f14, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/flt.s
data modify storage computer:cpu x31 set from storage computer:alu result
# bne x31, x0, 2524
execute store result score _rs1 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1712
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4232
return 1
