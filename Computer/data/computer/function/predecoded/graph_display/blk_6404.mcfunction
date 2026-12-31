# 3 instructions, from pc 6404 to 6412
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# or x17, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/or
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x16, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# bltu x16, x17, 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/bltu
data modify storage computer:cpu pc set value 6416
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 6464
return 1
