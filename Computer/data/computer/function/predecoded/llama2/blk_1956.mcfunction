# 3 instructions, from pc 1956 to 1964
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x15, 20(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# flw f8, 0(x27)
data modify storage computer:cpu pc set value 1960
data modify storage computer:cpu _mem_addr set from storage computer:cpu x27
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# beq x15, x0, 48
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1968
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2012
return 1
