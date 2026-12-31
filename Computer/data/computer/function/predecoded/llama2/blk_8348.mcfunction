# 7 instructions, from pc 8348 to 8372
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# sub x30, x27, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sub
data modify storage computer:cpu x30 set from storage computer:alu result
# add x15, x12, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x11, x30, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# add x15, x8, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# add x12, x12, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
# add x12, x8, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
# add x10, x15, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 8376
return 1
