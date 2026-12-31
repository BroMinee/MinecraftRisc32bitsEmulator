# 3 instructions, from pc 4108 to 4116
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x10, 12288
data modify storage computer:cpu x10 set value 12288
# addi x10, x10, -316
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-316]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-316}
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 4112
data modify storage computer:cpu x1 set value 4120
data modify storage computer:cpu pc set value 8228
return 1
