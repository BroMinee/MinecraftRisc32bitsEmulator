# 2 instructions, from pc 1292 to 1296
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x6, 0(x12)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# beq x6, x0, 676
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 1300
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1972
return 1
