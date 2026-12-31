# 7 instructions, from pc 2104 to 2128
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x16, 28(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# lw x29, 24(x2)
data modify storage computer:cpu pc set value 2108
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# lw x28, 20(x2)
data modify storage computer:cpu pc set value 2112
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
# lw x17, 16(x2)
data modify storage computer:cpu pc set value 2116
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# addi x31, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x30, x15, 1772
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1772
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2132
return 1
