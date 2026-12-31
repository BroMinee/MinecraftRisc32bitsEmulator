# 3 instructions, from pc 732 to 740
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x10, 8192
data modify storage computer:cpu x10 set value 8192
# addi x10, x10, 1668
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1668
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 5432
data modify storage computer:cpu x1 set value 744
data modify storage computer:cpu pc set value 6172
return 1
