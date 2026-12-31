# 4 instructions, from pc 3020 to 3032
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# flw f14, 0(x15)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x15, x15, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:4}
data modify storage computer:cpu x15 set from storage computer:alu result
# fmadd f15, f14, f14, f15
data modify storage computer:cpu pc set value 3028
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bne x18, x15, -12
execute store result score _rs1 alu run data get storage computer:cpu x18
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3036
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3020
return 1
