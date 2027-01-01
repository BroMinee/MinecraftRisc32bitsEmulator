# 2 instructions, from pc 11752 to 11756
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# srli x14, x13, 24
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":16777216},"right":256}
# bne x14, x0, 748
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 11760
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 12504
return 1
