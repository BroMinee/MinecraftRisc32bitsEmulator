# 5 instructions, from pc 2716 to 2732
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lbu x12, -1092(x9)
data modify storage computer:alu a set from storage computer:cpu x9
data modify storage computer:alu b set value -1092
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lbu x11, -1091(x8)
data modify storage computer:cpu pc set value 2720
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value -1091
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lui x10, 4096
data modify storage computer:cpu x10 set value 4096
# addi x10, x10, 1900
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1900
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 1476
data modify storage computer:cpu x1 set value 2736
data modify storage computer:cpu pc set value 4208
return 1
