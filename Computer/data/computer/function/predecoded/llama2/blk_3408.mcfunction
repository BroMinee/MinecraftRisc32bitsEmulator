# 4 instructions, from pc 3408 to 3420
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x13, x14, -97
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value -97
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# andi x13, x13, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# bgeu x12, x13, 724
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 3424
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4144
return 1
