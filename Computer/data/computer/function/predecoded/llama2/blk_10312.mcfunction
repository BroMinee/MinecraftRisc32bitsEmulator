# 4 instructions, from pc 10312 to 10324
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x6, -858992640
data modify storage computer:cpu x6 set value -858992640
# addi x6, x6, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x6",imm:-819}
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x12, x0, 0
data modify storage computer:cpu x12 set value 0
# addi x28, x0, 9
data modify storage computer:cpu x28 set value 9
data modify storage computer:cpu pc set value 10328
return 1
