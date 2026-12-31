# 7 instructions, from pc 464 to 488
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x13, 4(x8)
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lw x12, 36(x8)
data modify storage computer:cpu pc set value 468
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 36
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x11, 8(x8)
data modify storage computer:cpu pc set value 472
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x10, 40(x8)
data modify storage computer:cpu pc set value 476
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 40
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lui x8, 4096
data modify storage computer:cpu x8 set value 4096
# addi x8, x8, 1772
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1772
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# jal x1, 3436
data modify storage computer:cpu x1 set value 492
data modify storage computer:cpu pc set value 3924
return 1
