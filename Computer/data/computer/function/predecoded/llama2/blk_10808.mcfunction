# 4 instructions, from pc 10808 to 10820
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fcvt.w.s x15, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# fcvt.s.w f13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f13 set from storage computer:alu result
# feq.s x14, f13, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f11
function computer:instruction/feq.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 10824
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10836
return 1
