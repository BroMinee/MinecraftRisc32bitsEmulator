# 11 instructions, from pc 104 to 144
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# flw f23, -1784(x15)
data modify storage computer:cpu pc set value 108
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1784
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# lui x22, 4096
data modify storage computer:cpu x22 set value 4096
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# lui x21, 4096
data modify storage computer:cpu x21 set value 4096
# flw f22, -1780(x15)
data modify storage computer:cpu pc set value 124
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1780
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
# flw f25, -1800(x22)
data modify storage computer:cpu pc set value 128
data modify storage computer:alu a set from storage computer:cpu x22
data modify storage computer:alu b set value -1800
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f25 set from storage computer:alu result
# flw f8, -1776(x21)
data modify storage computer:cpu pc set value 132
data modify storage computer:alu a set from storage computer:cpu x21
data modify storage computer:alu b set value -1776
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# addi x20, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# lui x25, 4096
data modify storage computer:cpu x25 set value 4096
# lui x24, 4096
data modify storage computer:cpu x24 set value 4096
data modify storage computer:cpu pc set value 148
return 1
