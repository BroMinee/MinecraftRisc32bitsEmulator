# 3 instructions, from pc 1048 to 1056
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x13, 16384
data modify storage computer:cpu x13 set value 16384
# sb x15, -1049(x13)
data modify storage computer:cpu pc set value 1056
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value -1049
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1060
return 1
