# 5 instructions, from pc 1552 to 1568
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# rem x15, x9, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# fsgnj.s f10, f18, f18
data modify storage computer:cpu pc set value 1556
data modify storage computer:cpu rs1_val set from storage computer:cpu f18
data modify storage computer:cpu rs2_val set from storage computer:cpu f18
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fcvt.s.w f11, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f11 set from storage computer:alu result
# fdiv.s f11, f11, f9
data modify storage computer:cpu pc set value 1564
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# jal x1, 3840
data modify storage computer:cpu x1 set value 1572
data modify storage computer:cpu pc set value 5408
return 1
