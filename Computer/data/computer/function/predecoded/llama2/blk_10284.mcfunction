# 8 instructions, from pc 10284 to 10312
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# addi x15, x22, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x22",imm:4}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x20, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:4}
data modify storage computer:cpu x14 set from storage computer:alu result
# slt x15, x20, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/slt
data modify storage computer:cpu x15 set from storage computer:alu result
# slt x14, x22, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/slt
data modify storage computer:cpu x14 set from storage computer:alu result
# sltiu x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x15 set from storage computer:alu result
# sltiu x14, x14, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
# or x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x15 set compute default integer computer:alu/or_regs
# beq x15, x0, 564
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10316
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10876
return 1
