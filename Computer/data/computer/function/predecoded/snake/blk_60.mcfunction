# 4 instructions, from pc 60 to 72
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x16, 4096
data modify storage computer:cpu x16 set value 4096
# addi x21, x16, 2020
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},2020]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:2020}
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x15, x21, 0
data modify storage computer:cpu x15 set from storage computer:cpu x21
# addi x14, x21, 1024
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},1024]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x21",imm:1024}
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 76
return 1
