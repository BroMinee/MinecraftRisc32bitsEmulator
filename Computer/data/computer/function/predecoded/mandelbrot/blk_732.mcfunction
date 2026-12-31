# 3 instructions, from pc 732 to 740
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x8, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x15, x0, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x8, x15, -448
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 744
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 292
return 1
