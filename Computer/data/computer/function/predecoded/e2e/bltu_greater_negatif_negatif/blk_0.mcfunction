# 5 instructions, from pc 0 to 16
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x1, -805306368
data modify storage computer:cpu x1 set value -805306368
# addi x1, x1, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:2047}
data modify storage computer:cpu x1 set from storage computer:alu result
# lui x2, -805306368
data modify storage computer:cpu x2 set value -805306368
# addi x2, x2, 2046
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},2046]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:2046}
data modify storage computer:cpu x2 set from storage computer:alu result
# bltu x1, x2, -16
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/bltu
data modify storage computer:cpu pc set value 20
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 0
return 1
