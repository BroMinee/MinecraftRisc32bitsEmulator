# 6 instructions, from pc 1396 to 1416
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# flw f13, 0(x6)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x6
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f14, 0(x16)
data modify storage computer:cpu pc set value 1400
data modify storage computer:cpu _mem_addr set from storage computer:cpu x16
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x16, x16, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:4}
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x6, x6, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x6",imm:4}
data modify storage computer:cpu x6 set from storage computer:alu result
# fmadd f15, f13, f14, f15
data modify storage computer:cpu pc set value 1412
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bne x10, x16, -20
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x16
data modify storage computer:cpu pc set value 1420
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1396
return 1
