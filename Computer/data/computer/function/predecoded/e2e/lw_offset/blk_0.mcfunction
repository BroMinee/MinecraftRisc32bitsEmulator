# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x1, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# lw x2, 0(x1)
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu _mem_addr set from storage computer:cpu x1
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x2 set from storage computer:alu result
# lw x3, -4(x1)
data modify storage computer:cpu pc set value 8
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value -4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
# lw x4, 4(x1)
data modify storage computer:cpu pc set value 12
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
