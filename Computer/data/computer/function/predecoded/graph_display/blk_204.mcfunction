# 3 instructions, from pc 204 to 212
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x10, x2, 84
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},84]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:84}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x0, 252
data modify storage computer:cpu x11 set value 252
# jal x1, 9032
data modify storage computer:cpu x1 set value 216
data modify storage computer:cpu pc set value 9244
return 1
