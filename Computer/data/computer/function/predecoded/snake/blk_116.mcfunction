# 2 instructions, from pc 116 to 120
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x22, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# beq x10, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 124
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 136
return 1
