# 3 instructions, from pc 8 to 16
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x2, -805306368
data modify storage computer:cpu x2 set value -805306368
# addi x2, x2, 2046
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 2046
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# bltu x1, x2, -8
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/bltu
data modify storage computer:cpu pc set value 20
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8
return 1
