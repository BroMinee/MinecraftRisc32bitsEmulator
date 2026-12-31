# 3 instructions, from pc 5668 to 5676
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x0, 94
data modify storage computer:cpu x14 set value 94
# addi x17, x0, 7
data modify storage computer:cpu x17 set value 7
# beq x5, x14, -688
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 5680
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4988
return 1
