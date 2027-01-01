# 4 instructions, from pc 12784 to 12796
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# andi x15, x13, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 15
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x0, 9
data modify storage computer:cpu x13 set value 9
# addi x14, x15, 48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:48}
data modify storage computer:cpu x14 set from storage computer:alu result
# bltu x13, x15, 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 12800
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 12856
return 1
