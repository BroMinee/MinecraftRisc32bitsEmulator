# 3 instructions, from pc 1044 to 1052
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x28, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x28",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# srai x15, x15, 1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":2}
# bge x15, x28, 40
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1056
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1092
return 1
