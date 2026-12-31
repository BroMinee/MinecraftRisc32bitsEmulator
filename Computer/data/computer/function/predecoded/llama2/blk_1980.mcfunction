# 5 instructions, from pc 1980 to 1996
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# flw f14, 4(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fsgnj.s f15, f8, f8
data modify storage computer:cpu pc set value 1984
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x15, x15, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# flt.s x14, f8, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2000
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2004
return 1
