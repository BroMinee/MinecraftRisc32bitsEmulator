# 4 instructions, from pc 1572 to 1584
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fdiv.s f24, f25, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f25
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# fmul.s f24, f24, f26
data modify storage computer:cpu pc set value 1576
data modify storage computer:cpu rs1_val set from storage computer:cpu f24
data modify storage computer:cpu rs2_val set from storage computer:cpu f26
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# fsgnj.s f10, f24, f24
data modify storage computer:cpu pc set value 1580
data modify storage computer:cpu rs1_val set from storage computer:cpu f24
data modify storage computer:cpu rs2_val set from storage computer:cpu f24
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 3532
data modify storage computer:cpu x1 set value 1588
data modify storage computer:cpu pc set value 5116
return 1
