# 2 instructions, from pc 1040 to 1044
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# andi x15, x15, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 8
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, -460
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1048
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 584
return 1
