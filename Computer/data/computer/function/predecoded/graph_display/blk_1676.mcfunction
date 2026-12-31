# 4 instructions, from pc 1676 to 1688
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fcvt.w.s x29, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# fcvt.s.w f30, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f30 set from storage computer:alu result
# feq.s x31, f14, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/feq.s
data modify storage computer:cpu x31 set from storage computer:alu result
# beq x31, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1692
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1712
return 1
