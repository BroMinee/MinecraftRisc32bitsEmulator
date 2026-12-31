# 2 instructions, from pc 4240 to 4244
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, 32
data modify storage computer:cpu x14 set value 32
# bne x15, x14, -944
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4248
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3300
return 1
