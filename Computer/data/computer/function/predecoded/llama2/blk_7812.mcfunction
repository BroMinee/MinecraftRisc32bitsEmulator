# 4 instructions, from pc 7812 to 7824
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x6, -858992640
data modify storage computer:cpu x6 set value -858992640
# addi x6, x6, -819
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value -819
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x12, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x28, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 7828
return 1
