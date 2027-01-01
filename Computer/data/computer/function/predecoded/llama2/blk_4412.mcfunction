# 3 instructions, from pc 4412 to 4420
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x0, 32
data modify storage computer:cpu x15 set value 32
# addi x6, x10, 0
data modify storage computer:cpu x6 set from storage computer:cpu x10
# bgeu x15, x17, 136
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 4424
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4556
return 1
