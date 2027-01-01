# 3 instructions, from pc 5212 to 5220
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x10, 16384
data modify storage computer:cpu x10 set value 16384
# addi x10, x10, -892
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-892]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-892}
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 6312
data modify storage computer:cpu x1 set value 5224
data modify storage computer:cpu pc set value 11532
return 1
