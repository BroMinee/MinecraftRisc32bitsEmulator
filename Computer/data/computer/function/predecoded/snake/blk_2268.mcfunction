# 3 instructions, from pc 2268 to 2276
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x15, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x12, x15, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 32
function computer:instruction/andi
data modify storage computer:cpu x12 set from storage computer:alu result
# beq x12, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 2280
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2308
return 1
