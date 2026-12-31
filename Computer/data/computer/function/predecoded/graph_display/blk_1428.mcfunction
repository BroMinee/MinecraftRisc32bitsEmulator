# 4 instructions, from pc 1428 to 1440
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fcvt.w.s x11, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# fcvt.s.w f14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# feq.s x29, f31, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/feq.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1444
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1464
return 1
