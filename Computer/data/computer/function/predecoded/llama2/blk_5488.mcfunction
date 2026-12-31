# 6 instructions, from pc 5488 to 5508
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1884(x15)
data modify storage computer:cpu pc set value 5492
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1884
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x13, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# fle.s x14, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fle.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 508
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 5512
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6016
return 1
