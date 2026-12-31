# 2 instructions, from pc 760 to 764
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x10, 1(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# bne x10, x6, 3412
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 768
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4176
return 1
