# 3 instructions, from pc 1444 to 1452
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x31, 176(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 176
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x30, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# add x31, x31, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1456
return 1
