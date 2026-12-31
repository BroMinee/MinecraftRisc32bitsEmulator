# 5 instructions, from pc 1048 to 1064
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x15, 8(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lh x11, -1082(x21)
data modify storage computer:cpu pc set value 1052
data modify storage computer:alu a set from storage computer:cpu x21
data modify storage computer:alu b set value -1082
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x15, 0(x15)
data modify storage computer:cpu pc set value 1056
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x14, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, -532
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1068
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 532
return 1
