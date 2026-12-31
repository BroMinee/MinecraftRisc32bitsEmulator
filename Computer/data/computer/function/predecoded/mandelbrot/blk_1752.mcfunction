# 3 instructions, from pc 1752 to 1760
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x6, x6, -32
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},-32]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x6",imm:-32}
data modify storage computer:cpu x6 set from storage computer:alu result
# andi x14, x6, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# bltu x23, x14, 424
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 1764
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2184
return 1
