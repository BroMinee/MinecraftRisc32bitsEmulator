# 4 instructions, from pc 4744 to 4756
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x10, 8192
data modify storage computer:cpu x10 set value 8192
# addi x10, x10, 1260
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},1260]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:1260}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x14, x0, 0
data modify storage computer:cpu x14 set value 0
# addi x17, x0, 5
data modify storage computer:cpu x17 set value 5
data modify storage computer:cpu pc set value 4760
return 1
