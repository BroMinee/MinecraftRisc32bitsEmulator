# 3 instructions, from pc 11956 to 11964
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x5, 268304384
data modify storage computer:cpu x5 set value 268304384
# addi x14, x12, 0
data modify storage computer:cpu x14 set from storage computer:cpu x12
# addi x5, x5, 1284
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},1284]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:1284}
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 11968
return 1
