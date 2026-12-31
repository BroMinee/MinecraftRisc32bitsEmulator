# 2 instructions, from pc 4356 to 4360
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, 46
data modify storage computer:cpu x14 set value 46
# beq x5, x14, 112
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4364
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4472
return 1
