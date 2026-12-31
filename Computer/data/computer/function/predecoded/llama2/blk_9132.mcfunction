# 3 instructions, from pc 9132 to 9140
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# sub x15, x0, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x17, x15, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 3
function computer:instruction/andi
data modify storage computer:cpu x17 set from storage computer:alu result
# beq x17, x0, 52
execute store result score _rs1 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 9144
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 9192
return 1
