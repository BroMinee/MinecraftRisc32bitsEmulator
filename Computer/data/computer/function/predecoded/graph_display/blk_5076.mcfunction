# 3 instructions, from pc 5076 to 5084
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x30, x5, -8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},-8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:-8}
data modify storage computer:cpu x30 set from storage computer:alu result
# andi x30, x30, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x30 set from storage computer:alu result
# bgeu x24, x30, 468
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5088
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5552
return 1
