# 2 instructions, from pc 9040 to 9044
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x12, x14, 87
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 87
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# jal x0, -372
data modify storage computer:cpu pc set value 8672
return 1
