# 3 instructions, from pc 9644 to 9652
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x12, x20, 0
data modify storage computer:cpu x12 set from storage computer:cpu x20
# addi x20, x20, 7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},7]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:7}
data modify storage computer:cpu x20 set from storage computer:alu result
# jal x0, -536
data modify storage computer:cpu pc set value 9116
return 1
