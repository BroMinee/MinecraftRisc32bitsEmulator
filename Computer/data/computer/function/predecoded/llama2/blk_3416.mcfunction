# 2 instructions, from pc 3416 to 3420
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 1
data modify storage computer:cpu x15 set value 1
# beq x9, x15, 868
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3424
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4288
return 1
