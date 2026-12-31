# 3 instructions, from pc 932 to 940
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# lbu x15, -1050(x15)
data modify storage computer:cpu pc set value 936
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1050
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 480
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 944
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1420
return 1
