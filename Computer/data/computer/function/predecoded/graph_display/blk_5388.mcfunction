# 6 instructions, from pc 5388 to 5408
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x17, x12, 320
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 320
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x10, x31, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# add x17, x17, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
# add x13, x31, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x31, x0, 254
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 254
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# jal x0, 60
data modify storage computer:cpu pc set value 5468
return 1
