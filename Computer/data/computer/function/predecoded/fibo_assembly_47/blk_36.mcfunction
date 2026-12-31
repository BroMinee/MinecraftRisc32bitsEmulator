# 5 instructions, from pc 36 to 52
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# add x4, x5, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/add
data modify storage computer:cpu x4 set from storage computer:alu result
# ori x5, x6, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 0
function computer:instruction/ori
data modify storage computer:cpu x5 set from storage computer:alu result
# ori x6, x4, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu imm set value 0
function computer:instruction/ori
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x8, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# jal x0, -20
data modify storage computer:cpu pc set value 32
return 1
