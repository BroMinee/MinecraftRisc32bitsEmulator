# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x2, x0, 1094
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1094
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# srli x3, x2, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":1073741824},"right":2},-1073741824]}]}
# srli x3, x3, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":1073741824},"right":2},-1073741824]}]}
# srli x4, x2, 2
data modify storage computer:cpu x4 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":4},"right":1073741824}
# lui x1, -2147483648
data modify storage computer:cpu x1 set value -2147483648
# srli x5, x1, 31
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},"right":1073741824},"right":2},"right":2}
data modify storage computer:cpu pc set value 24
return 1
