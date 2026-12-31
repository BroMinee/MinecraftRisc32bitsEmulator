# 4 instructions, from pc 156 to 168
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lbu x14, 0(x12)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x13, x14, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 32
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
# andi x11, x14, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 16
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# beq x13, x0, 304
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 172
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 472
return 1
