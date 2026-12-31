# 2 instructions, from pc 3452 to 3456
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, 60
data modify storage computer:cpu x14 set value 60
# bne x15, x14, 688
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3460
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4144
return 1
