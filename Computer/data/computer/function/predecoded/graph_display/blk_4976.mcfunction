# 3 instructions, from pc 4976 to 4984
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x0, 43
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 43
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x17, x0, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# bne x5, x14, 696
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4988
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5680
return 1
