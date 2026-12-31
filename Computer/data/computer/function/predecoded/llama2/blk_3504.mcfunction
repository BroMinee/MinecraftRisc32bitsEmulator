# 4 instructions, from pc 3504 to 3516
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x14, -97
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-97]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:-97}
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x0, 5
data modify storage computer:cpu x13 set value 5
# bgeu x13, x15, 1036
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 3520
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4552
return 1
