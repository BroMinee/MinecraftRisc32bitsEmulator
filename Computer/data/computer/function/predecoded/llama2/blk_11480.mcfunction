# 2 instructions, from pc 11480 to 11484
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x18, x8, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:1}
data modify storage computer:cpu x18 set from storage computer:alu result
# bltu x18, x19, -44
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bltu
data modify storage computer:cpu pc set value 11488
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11440
return 1
