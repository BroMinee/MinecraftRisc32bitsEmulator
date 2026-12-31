# 32 instructions, from pc 4484 to 4608
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fadd.s f13, f14, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# flw f12, 1768(x14)
data modify storage computer:cpu pc set value 4492
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 1768
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# flw f14, 1772(x14)
data modify storage computer:cpu pc set value 4500
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 1772
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fcvt.w.s x14, f13
data modify storage computer:cpu pc set value 4504
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# flw f3, 1744(x15)
data modify storage computer:cpu pc set value 4512
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1744
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fcvt.s.w f10, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f10 set from storage computer:alu result
# flw f5, 1780(x13)
data modify storage computer:cpu pc set value 4520
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 1780
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# fnmsub f10, f10, f12, f15
data modify storage computer:cpu pc set value 4528
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f12
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# flw f13, 1736(x13)
data modify storage computer:cpu pc set value 4536
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 1736
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f4, 1784(x15)
data modify storage computer:cpu pc set value 4540
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1784
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# fdiv.s f14, f10, f14
data modify storage computer:cpu pc set value 4548
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f7, f10, f3
data modify storage computer:cpu pc set value 4552
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f3
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# fadd.s f15, f10, f13
data modify storage computer:cpu pc set value 4556
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f6, 1776(x13)
data modify storage computer:cpu pc set value 4564
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 1776
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f2, 1788(x15)
data modify storage computer:cpu pc set value 4568
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1788
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmul.s f7, f7, f10
data modify storage computer:cpu pc set value 4572
data modify storage computer:cpu rs1_val set from storage computer:cpu f7
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# fdiv.s f5, f10, f5
data modify storage computer:cpu pc set value 4576
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# fmul.s f6, f10, f6
data modify storage computer:cpu pc set value 4580
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f6
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f0, 1796(x15)
data modify storage computer:cpu pc set value 4588
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1796
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fadd.s f15, f15, f7
data modify storage computer:cpu pc set value 4592
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f7
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f11, 1800(x15)
data modify storage computer:cpu pc set value 4600
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1800
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fdiv.s f4, f10, f4
data modify storage computer:cpu pc set value 4604
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f4
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
data modify storage computer:cpu pc set value 4612
return 1
