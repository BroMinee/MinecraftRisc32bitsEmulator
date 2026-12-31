# 2 instructions, from pc 3688 to 3692
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x13, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# bgeu x12, x13, 1024
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 3696
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4716
return 1
