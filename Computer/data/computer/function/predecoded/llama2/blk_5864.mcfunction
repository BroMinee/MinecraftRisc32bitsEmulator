# 3 instructions, from pc 5864 to 5872
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fsgnj.s f15, f17, f17
data modify storage computer:cpu rs1_val set from storage computer:cpu f17
data modify storage computer:cpu rs2_val set from storage computer:cpu f17
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# jal x0, -148
data modify storage computer:cpu pc set value 5724
return 1
