# 8 instructions, from pc 1624 to 1652
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lui x28, 4096
data modify storage computer:cpu x28 set value 4096
# lui x16, 268304384
data modify storage computer:cpu x16 set value 268304384
# addi x16, x16, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x28, x28, -280
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value -280
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x11, x0, 37
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 37
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x17, x0, 251
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 251
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x29, x0, 21
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 21
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1656
return 1
