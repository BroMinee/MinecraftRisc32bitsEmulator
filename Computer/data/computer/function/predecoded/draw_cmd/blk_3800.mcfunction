# 5 instructions, from pc 3800 to 3816
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x9, x9, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# add x18, x18, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/add
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x19, x19, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
data modify storage computer:cpu x19 set from storage computer:alu result
# add x20, x20, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/add
data modify storage computer:cpu x20 set from storage computer:alu result
# bne x9, x27, -252
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3820
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3564
return 1
