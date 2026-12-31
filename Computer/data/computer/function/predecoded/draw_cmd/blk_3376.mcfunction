# 2 instructions, from pc 3376 to 3380
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lw x23, 124(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 124
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# jal x0, -1092
data modify storage computer:cpu pc set value 2288
return 1
