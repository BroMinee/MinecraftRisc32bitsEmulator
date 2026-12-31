# 7 instructions, from pc 3656 to 3680
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# fmul.s f14, f15, f7
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f7
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fdiv.s f15, f14, f1
data modify storage computer:cpu pc set value 3660
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fcvt.w.s x29, f15
data modify storage computer:cpu pc set value 3664
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# fcvt.s.w f15, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f15 set from storage computer:alu result
# fnmsub f15, f15, f1, f14
data modify storage computer:cpu pc set value 3672
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f14
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x29, f6, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f6
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, 280
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 3684
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3960
return 1
