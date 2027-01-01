# 5 instructions, from pc 3360 to 3376
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x12, x10, 0
data modify storage computer:cpu x12 set from storage computer:cpu x10
# lui x10, 16384
data modify storage computer:cpu x10 set value 16384
# addi x11, x8, 0
data modify storage computer:cpu x11 set from storage computer:cpu x8
# addi x10, x10, -928
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-928]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-928}
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 8156
data modify storage computer:cpu x1 set value 3380
data modify storage computer:cpu pc set value 11532
return 1
