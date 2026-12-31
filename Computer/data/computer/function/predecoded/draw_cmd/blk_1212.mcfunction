# 8 instructions, from pc 1212 to 1240
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lui x31, 1605632
data modify storage computer:cpu x31 set value 1605632
# lui x15, 802816
data modify storage computer:cpu x15 set value 802816
# addi x31, x31, -18
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value -18
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x15, x15, -9
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -9
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x29, x0, -1095
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1095
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x30, x0, -533
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -533
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x11, x0, -350
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -350
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# jal x0, -180
data modify storage computer:cpu pc set value 1060
return 1
