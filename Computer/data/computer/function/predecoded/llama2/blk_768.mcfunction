# 3 instructions, from pc 768 to 776
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x10, 8192
data modify storage computer:cpu x10 set value 8192
# addi x10, x10, 1696
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1696
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 5396
data modify storage computer:cpu x1 set value 780
data modify storage computer:cpu pc set value 6172
return 1
