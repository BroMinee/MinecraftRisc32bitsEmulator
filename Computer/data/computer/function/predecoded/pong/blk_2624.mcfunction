# 5 instructions, from pc 2624 to 2640
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x8, 8192
data modify storage computer:cpu x8 set value 8192
# lbu x10, -1091(x8)
data modify storage computer:cpu pc set value 2628
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value -1091
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x2, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# lui x9, 8192
data modify storage computer:cpu x9 set value 8192
# jal x1, 3148
data modify storage computer:cpu x1 set value 2644
data modify storage computer:cpu pc set value 5788
return 1
