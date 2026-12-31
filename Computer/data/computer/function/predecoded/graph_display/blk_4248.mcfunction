# 3 instructions, from pc 4248 to 4256
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x31, x31, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x31",imm:1}
data modify storage computer:cpu x31 set from storage computer:alu result
# fmul.s f14, f14, f15
data modify storage computer:cpu pc set value 4252
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# bne x29, x31, -8
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 4260
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4248
return 1
