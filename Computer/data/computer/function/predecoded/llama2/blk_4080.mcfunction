# 5 instructions, from pc 4080 to 4096
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x15, 8388608
data modify storage computer:cpu x15 set value 8388608
# addi x15, x15, 19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},19]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:19}
data modify storage computer:cpu x15 set from storage computer:alu result
# srl x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/srl
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 1212
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4100
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5308
return 1
