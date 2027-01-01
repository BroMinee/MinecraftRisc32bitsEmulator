# 2 instructions, from pc 11452 to 11456
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# andi x14, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, -28
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 11460
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11428
return 1
