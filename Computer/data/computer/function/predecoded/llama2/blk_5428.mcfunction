# 2 instructions, from pc 5428 to 5432
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x30, 16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},16]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:16}
data modify storage computer:cpu x30 set from storage computer:alu result
# jal x0, -240
data modify storage computer:cpu pc set value 5192
return 1
