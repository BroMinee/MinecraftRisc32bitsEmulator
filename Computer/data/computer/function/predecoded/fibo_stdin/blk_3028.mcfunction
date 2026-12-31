# 4 instructions, from pc 3028 to 3040
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x8, 28(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# lw x9, 24(x2)
data modify storage computer:cpu pc set value 3032
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x10, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x0, -1384
data modify storage computer:cpu pc set value 1656
return 1
