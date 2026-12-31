# 3 instructions, from pc 4236 to 4244
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x31, 8192
data modify storage computer:cpu x31 set value 8192
# flw f14, 1428(x31)
data modify storage computer:cpu pc set value 4240
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 1428
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x31, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 4248
return 1
