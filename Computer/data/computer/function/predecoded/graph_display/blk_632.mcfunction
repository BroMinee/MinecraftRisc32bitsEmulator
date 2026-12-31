# 2 instructions, from pc 632 to 636
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lui x8, 8192
data modify storage computer:cpu x8 set value 8192
# addi x11, x2, 336
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},336]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:336}
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 640
return 1
