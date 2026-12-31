# 6 instructions, from pc 424 to 444
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x23, 268304384
data modify storage computer:cpu x23 set value 268304384
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# lbu x15, -1096(x15)
data modify storage computer:cpu pc set value 432
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1096
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x14, 768(x23)
data modify storage computer:cpu pc set value 436
data modify storage computer:alu a set from storage computer:cpu x23
data modify storage computer:alu b set value 768
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x23, x23, 768
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu imm set value 768
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# bne x15, x0, 2100
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 448
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2544
return 1
