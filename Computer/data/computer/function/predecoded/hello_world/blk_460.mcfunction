# 3 instructions, from pc 460 to 468
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x6, x31, 0
data modify storage computer:cpu x6 set from storage computer:cpu x31
# addi x31, x31, 7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},7]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x31",imm:7}
data modify storage computer:cpu x31 set from storage computer:alu result
# jal x0, -356
data modify storage computer:cpu pc set value 112
return 1
