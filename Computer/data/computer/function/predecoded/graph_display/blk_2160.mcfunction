# 16 instructions, from pc 2160 to 2220
execute unless score _n_cycles Time matches 16.. run return fail
scoreboard players remove _n_cycles Time 16
scoreboard players add cycle stats 16
scoreboard players add pc_predecoded_hit alu 16
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f30, 1448(x29)
data modify storage computer:cpu pc set value 2164
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1448
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f14, 1500(x29)
data modify storage computer:cpu pc set value 2172
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1500
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f30, f15, f30
data modify storage computer:cpu pc set value 2176
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f29, 1452(x29)
data modify storage computer:cpu pc set value 2184
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1452
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f31, 1436(x29)
data modify storage computer:cpu pc set value 2192
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1436
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fadd.s f14, f30, f14
data modify storage computer:cpu pc set value 2196
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fdiv.s f15, f14, f29
data modify storage computer:cpu pc set value 2200
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fcvt.w.s x29, f15
data modify storage computer:cpu pc set value 2204
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# fcvt.s.w f15, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f15 set from storage computer:alu result
# fnmsub f15, f15, f29, f14
data modify storage computer:cpu pc set value 2212
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
data modify storage computer:cpu rs3_val set from storage computer:cpu f14
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x29, f31, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, 1764
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 2224
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3984
return 1
