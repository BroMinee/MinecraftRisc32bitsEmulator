# 4 instructions, from pc 4064 to 4076
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x14, x23, -9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},-9]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x23",imm:-9}
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x14, x14, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 23
data modify storage computer:cpu x15 set value 23
# bltu x15, x14, 1232
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4080
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5308
return 1
