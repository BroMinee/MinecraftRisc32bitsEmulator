# 2 instructions, from pc 704 to 708
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# andi x13, x14, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 4
function computer:instruction/andi
data modify storage computer:cpu x13 set from storage computer:alu result
# bne x13, x0, -452
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 712
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 256
return 1
