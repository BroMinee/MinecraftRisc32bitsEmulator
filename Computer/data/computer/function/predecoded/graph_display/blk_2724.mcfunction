# 15 instructions, from pc 2724 to 2780
execute unless score _n_cycles Time matches 15.. run return fail
scoreboard players remove _n_cycles Time 15
scoreboard players add cycle stats 15
scoreboard players add pc_predecoded_hit alu 15
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f31, 1500(x29)
data modify storage computer:cpu pc set value 2728
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1500
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f14, 1448(x29)
data modify storage computer:cpu pc set value 2736
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1448
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f29, 1452(x29)
data modify storage computer:cpu pc set value 2744
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1452
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fmadd f14, f15, f14, f31
data modify storage computer:cpu pc set value 2748
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
data modify storage computer:cpu rs3_val set from storage computer:cpu f31
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f30, 1436(x29)
data modify storage computer:cpu pc set value 2756
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1436
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fdiv.s f15, f14, f29
data modify storage computer:cpu pc set value 2760
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fcvt.w.s x29, f15
data modify storage computer:cpu pc set value 2764
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# fcvt.s.w f15, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f15 set from storage computer:alu result
# fnmsub f15, f15, f29, f14
data modify storage computer:cpu pc set value 2772
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
data modify storage computer:cpu rs3_val set from storage computer:cpu f14
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x29, f30, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, 1156
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 2784
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3936
return 1
