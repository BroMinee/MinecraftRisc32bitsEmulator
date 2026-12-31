# 3 instructions, from pc 5312 to 5320
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x0, 15
data modify storage computer:cpu x15 set value 15
# addi x2, x2, -144
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-144]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-144}
data modify storage computer:cpu x2 set from storage computer:alu result
# bge x15, x13, 1268
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5324
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6588
return 1
