# 2 instructions, from pc 6152 to 6156
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x13, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# beq x8, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 6160
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6220
return 1
