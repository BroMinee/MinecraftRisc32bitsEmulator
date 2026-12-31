# 3 instructions, from pc 20 to 28
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x2, x2, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1}
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x1, x1, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:1}
data modify storage computer:cpu x1 set from storage computer:alu result
# beq x2, x3, 8
execute store result score _rs1 alu run data get storage computer:cpu x2
execute store result score _rs2 alu run data get storage computer:cpu x3
data modify storage computer:cpu pc set value 32
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 36
return 1
