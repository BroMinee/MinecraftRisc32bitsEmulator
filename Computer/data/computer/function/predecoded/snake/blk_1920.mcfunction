# 2 instructions, from pc 1920 to 1924
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x12, x15, -864
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1928
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1060
return 1
