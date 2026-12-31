# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x2, -999817216
data modify storage computer:cpu x2 set value -999817216
# addi x2, x2, 1094
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 1094
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# srai x3, x2, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":2}
# srai x3, x3, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":2}
# srai x4, x2, 2
data modify storage computer:cpu x4 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":4}
# srai x5, x2, 15
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":32768}
data modify storage computer:cpu pc set value 24
return 1
