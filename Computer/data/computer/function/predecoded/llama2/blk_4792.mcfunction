# 2 instructions, from pc 4792 to 4796
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x9, 0(x27)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x27
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# bne x9, x0, -580
execute store result score _rs1 alu run data get storage computer:cpu x9
data modify storage computer:cpu pc set value 4800
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4216
return 1
