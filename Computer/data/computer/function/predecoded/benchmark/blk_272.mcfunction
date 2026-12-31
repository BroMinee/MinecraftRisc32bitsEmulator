# 3 instructions, from pc 272 to 280
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fclass.s x20, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
function computer:instruction/fclass.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x10, 0(x31)
data modify storage computer:cpu pc set value 276
data modify storage computer:cpu _mem_addr set from storage computer:cpu x31
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# beq x7, x10, 44
execute store result score _rs1 alu run data get storage computer:cpu x7
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 284
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 324
return 1
