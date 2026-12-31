# 3 instructions, from pc 864 to 872
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x5, 1(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x5, x0, -548
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 876
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 324
return 1
