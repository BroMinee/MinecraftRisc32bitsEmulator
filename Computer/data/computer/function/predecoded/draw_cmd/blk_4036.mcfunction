# 2 instructions, from pc 4036 to 4040
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sub x24, x9, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/sub
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x16, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 4044
return 1
