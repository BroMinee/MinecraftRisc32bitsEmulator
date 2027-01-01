# 2 instructions, from pc 4784 to 4788
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x27, x27, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:1}
data modify storage computer:cpu x27 set from storage computer:alu result
# jal x1, 2972
data modify storage computer:cpu x1 set value 4792
data modify storage computer:cpu pc set value 7760
return 1
