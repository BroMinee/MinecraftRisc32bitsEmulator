# 4 instructions, from pc 5484 to 5496
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# addi x13, x13, -840
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-840]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:-840}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, 8
data modify storage computer:cpu x12 set value 8
# jal x1, 7924
data modify storage computer:cpu x1 set value 5500
data modify storage computer:cpu pc set value 13420
return 1
