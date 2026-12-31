# 2 instructions, from pc 5608 to 5612
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x21, x19, 2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},2]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x19",imm:2}
data modify storage computer:cpu x21 set from storage computer:alu result
# jal x0, -476
data modify storage computer:cpu pc set value 5136
return 1
