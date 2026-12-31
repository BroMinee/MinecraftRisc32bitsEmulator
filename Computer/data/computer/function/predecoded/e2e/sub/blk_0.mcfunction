# 10 instructions, from pc 0 to 36
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# addi x1, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x2, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# sub x3, x2, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/sub
data modify storage computer:cpu x3 set from storage computer:alu result
# sub x4, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sub
data modify storage computer:cpu x4 set from storage computer:alu result
# sub x5, x3, x3
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu rs2_val set from storage computer:cpu x3
function computer:instruction/sub
data modify storage computer:cpu x5 set from storage computer:alu result
# sub x6, x0, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sub
data modify storage computer:cpu x6 set from storage computer:alu result
# sub x7, x4, x3
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x3
function computer:instruction/sub
data modify storage computer:cpu x7 set from storage computer:alu result
# sub x8, x3, x4
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu rs2_val set from storage computer:cpu x4
function computer:instruction/sub
data modify storage computer:cpu x8 set from storage computer:alu result
# sub x9, x3, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/sub
data modify storage computer:cpu x9 set from storage computer:alu result
# sub x10, x8, x3
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x3
function computer:instruction/sub
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 40
return 1
