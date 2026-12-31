# 4 instructions, from pc 1084 to 1096
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x29, x29, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x29",imm:1}
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x15, x0, 64
data modify storage computer:cpu x15 set value 64
# addi x31, x31, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x31",imm:4}
data modify storage computer:cpu x31 set from storage computer:alu result
# bne x29, x15, -456
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1100
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 640
return 1
