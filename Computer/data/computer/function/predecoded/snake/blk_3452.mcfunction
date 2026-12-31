# 2 instructions, from pc 3452 to 3456
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x6, 2(x10)
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value 2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# beq x6, x0, 312
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 3460
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3768
return 1
