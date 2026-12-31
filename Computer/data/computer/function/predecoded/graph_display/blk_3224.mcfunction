# 2 instructions, from pc 3224 to 3228
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# slli x25, x20, 16
data modify storage computer:cpu x25 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":32768},"right":2},-2147483648]}]}
# srli x25, x25, 16
data modify storage computer:cpu x25 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":65536},"right":65536}
data modify storage computer:cpu pc set value 3232
return 1
