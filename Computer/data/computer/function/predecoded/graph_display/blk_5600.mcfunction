# 2 instructions, from pc 5600 to 5604
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# bgeu x31, x9, -56
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5608
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5548
return 1
