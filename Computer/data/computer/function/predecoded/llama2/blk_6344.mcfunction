# 3 instructions, from pc 6344 to 6352
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x10, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x11, 0(x11)
data modify storage computer:cpu pc set value 6348
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# jal x0, 5464
data modify storage computer:cpu pc set value 11816
return 1
