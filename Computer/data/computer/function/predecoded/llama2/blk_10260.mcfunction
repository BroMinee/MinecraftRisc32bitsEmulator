# 5 instructions, from pc 10260 to 10276
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x16, -858992640
data modify storage computer:cpu x16 set value -858992640
# addi x16, x16, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:-819}
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x14, x10, 0
data modify storage computer:cpu x14 set from storage computer:cpu x10
# addi x15, x0, 1
data modify storage computer:cpu x15 set value 1
# addi x17, x0, 99
data modify storage computer:cpu x17 set value 99
data modify storage computer:cpu pc set value 10280
return 1
