# 3 instructions, from pc 7572 to 7580
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# addi x15, x15, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# jal x0, -1288
data modify storage computer:cpu pc set value 6292
return 1
