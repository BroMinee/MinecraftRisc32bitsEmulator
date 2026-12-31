# 6 instructions, from pc 3276 to 3296
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lw x15, 252(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 252
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# add x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x11, 0(x15)
data modify storage computer:cpu pc set value 3288
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lbu x15, 0(x11)
data modify storage computer:cpu pc set value 3292
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x20, x13, 744
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 3300
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4040
return 1
