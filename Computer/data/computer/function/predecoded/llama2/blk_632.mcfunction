# 5 instructions, from pc 632 to 648
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x10, 124(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 124
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x21, 252(x2)
data modify storage computer:cpu pc set value 636
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 252
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x8, x8, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x10, x10, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 7256
data modify storage computer:cpu x1 set value 652
data modify storage computer:cpu pc set value 7904
return 1
