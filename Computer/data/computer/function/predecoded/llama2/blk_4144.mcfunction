# 4 instructions, from pc 4144 to 4156
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x14, x14, -87
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value -87
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# or x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# jal x0, -392
data modify storage computer:cpu pc set value 3764
return 1
