# 3 instructions, from pc 2184 to 2192
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x6, 0(x28)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x28
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x28, x28, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# bne x6, x0, -464
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 2196
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1728
return 1
