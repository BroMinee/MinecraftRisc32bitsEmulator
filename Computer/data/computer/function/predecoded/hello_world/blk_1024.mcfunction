# 2 instructions, from pc 1024 to 1028
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# andi x12, x14, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 16
function computer:instruction/andi
data modify storage computer:cpu x12 set from storage computer:alu result
# beq x12, x0, 40
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 1032
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1068
return 1
