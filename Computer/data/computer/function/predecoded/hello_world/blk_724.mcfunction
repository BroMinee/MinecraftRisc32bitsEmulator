# 3 instructions, from pc 724 to 732
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# or x16, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/or
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x15, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bltu x15, x16, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/bltu
data modify storage computer:cpu pc set value 736
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 776
return 1
