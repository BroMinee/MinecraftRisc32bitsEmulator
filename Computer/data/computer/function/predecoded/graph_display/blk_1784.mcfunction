# 6 instructions, from pc 1784 to 1804
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# fcvt.s.w f29, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x29, x29, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x29",imm:1}
data modify storage computer:cpu x29 set from storage computer:alu result
# fdiv.s f29, f15, f29
data modify storage computer:cpu pc set value 1792
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fmul.s f15, f15, f8
data modify storage computer:cpu pc set value 1796
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f30, f30, f29
data modify storage computer:cpu pc set value 1800
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# bne x29, x31, -20
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1808
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1784
return 1
