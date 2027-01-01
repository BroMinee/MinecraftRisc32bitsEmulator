# 2 instructions, from pc 12640 to 12644
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# srli x14, x13, 12
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":4096},"right":1048576}
# andi x14, x14, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 15
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 12648
return 1
