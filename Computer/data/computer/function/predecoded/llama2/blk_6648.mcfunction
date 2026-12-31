# 4 instructions, from pc 6648 to 6660
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x16, x0, 16
data modify storage computer:cpu x16 set value 16
# addi x15, x16, 31
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},31]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:31}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x17, x16, 47
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},47]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:47}
data modify storage computer:cpu x17 set from storage computer:alu result
# bge x15, x13, -52
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6664
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6608
return 1
