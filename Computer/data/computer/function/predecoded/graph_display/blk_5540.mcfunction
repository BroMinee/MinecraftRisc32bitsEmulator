# 2 instructions, from pc 5540 to 5544
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x0, 2
data modify storage computer:cpu x30 set value 2
# beq x17, x24, 8
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 5548
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5552
return 1
