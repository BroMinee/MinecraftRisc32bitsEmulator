# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x1, 1048576
data modify storage computer:cpu x1 set value 1048576
# addi x1, x1, 272
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},272]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:272}
data modify storage computer:cpu x1 set from storage computer:alu result
# lui x2, 1048576
data modify storage computer:cpu x2 set value 1048576
# addi x2, x2, 272
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},272]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:272}
data modify storage computer:cpu x2 set from storage computer:alu result
# div x3, x2, x1
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
# div x4, x1, x2
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
