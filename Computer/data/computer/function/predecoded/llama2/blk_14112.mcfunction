# 2 instructions, from pc 14112 to 14116
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# srli x24, x24, 1
data modify storage computer:cpu x24 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},"right":1073741824},"right":2},-1073741824]}]}
# bne x24, x0, -608
execute store result score _rs1 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 14120
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 13508
return 1
