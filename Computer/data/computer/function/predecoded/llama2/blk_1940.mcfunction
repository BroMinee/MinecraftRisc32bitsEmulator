# 4 instructions, from pc 1940 to 1952
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x14, 244(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 244
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x26, x26, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# add x24, x24, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/add
data modify storage computer:cpu x24 set from storage computer:alu result
# jal x0, -80
data modify storage computer:cpu pc set value 1872
return 1
