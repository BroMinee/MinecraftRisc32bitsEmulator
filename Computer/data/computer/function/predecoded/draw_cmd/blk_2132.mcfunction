# 7 instructions, from pc 2132 to 2156
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x8, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# add x21, x21, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x21 set from storage computer:alu result
# add x19, x19, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/add
data modify storage computer:cpu x19 set from storage computer:alu result
# sub x9, x9, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/sub
data modify storage computer:cpu x9 set from storage computer:alu result
# add x20, x20, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/add
data modify storage computer:cpu x20 set from storage computer:alu result
# sub x18, x18, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/sub
data modify storage computer:cpu x18 set from storage computer:alu result
# bne x8, x17, -312
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 2160
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1844
return 1
