# 2 instructions, from pc 812 to 816
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x10, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# bne x14, x10, -32
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 820
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 784
return 1
