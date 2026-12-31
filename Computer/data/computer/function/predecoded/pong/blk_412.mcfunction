# 3 instructions, from pc 412 to 420
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x10, 4096
data modify storage computer:cpu x10 set value 4096
# addi x10, x10, 1844
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1844
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 3788
data modify storage computer:cpu x1 set value 424
data modify storage computer:cpu pc set value 4208
return 1
