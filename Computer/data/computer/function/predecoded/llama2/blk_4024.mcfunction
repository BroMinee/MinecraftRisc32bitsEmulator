# 4 instructions, from pc 4024 to 4036
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x14, x14, -55
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-55]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:-55}
data modify storage computer:cpu x14 set from storage computer:alu result
# or x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x15 set compute default integer computer:alu/or_regs
# andi x15, x15, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# jal x0, 1240
data modify storage computer:cpu pc set value 5276
return 1
