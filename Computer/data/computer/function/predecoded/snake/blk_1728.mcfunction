# 4 instructions, from pc 1728 to 1740
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lhu x11, -1052(x8)
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value -1052
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lui x10, 4096
data modify storage computer:cpu x10 set value 4096
# addi x10, x10, 964
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 964
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 1532
data modify storage computer:cpu x1 set value 1744
data modify storage computer:cpu pc set value 3272
return 1
