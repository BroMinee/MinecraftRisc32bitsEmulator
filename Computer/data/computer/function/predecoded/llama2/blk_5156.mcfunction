# 2 instructions, from pc 5156 to 5160
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x17, x0, 31
data modify storage computer:cpu x17 set value 31
# bge x17, x13, 1084
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5164
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6244
return 1
