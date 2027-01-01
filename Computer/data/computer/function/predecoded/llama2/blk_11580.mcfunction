# 8 instructions, from pc 11580 to 11608
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lui x28, 16384
data modify storage computer:cpu x28 set value 16384
# lui x16, 268304384
data modify storage computer:cpu x16 set value 268304384
# addi x16, x16, 1284
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},1284]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:1284}
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x28, x28, -232
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},-232]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x28",imm:-232}
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x11, x0, 37
data modify storage computer:cpu x11 set value 37
# addi x17, x0, 251
data modify storage computer:cpu x17 set value 251
# addi x29, x0, 21
data modify storage computer:cpu x29 set value 21
data modify storage computer:cpu pc set value 11612
return 1
