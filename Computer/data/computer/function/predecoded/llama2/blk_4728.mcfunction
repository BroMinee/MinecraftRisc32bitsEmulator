# 2 instructions, from pc 4728 to 4732
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 32
data modify storage computer:cpu x15 set value 32
# bne x9, x15, -44
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4736
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4688
return 1
