# 4 instructions, from pc 3832 to 3844
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x14, x15, -32
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -32
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x14, x14, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 94
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 94
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# bgeu x13, x14, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 3848
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 3884
return 1
