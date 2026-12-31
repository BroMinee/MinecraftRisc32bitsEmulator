# 2 instructions, from pc 4076 to 4080
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fadd.s f14, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# jal x0, -1568
data modify storage computer:cpu pc set value 2512
return 1
