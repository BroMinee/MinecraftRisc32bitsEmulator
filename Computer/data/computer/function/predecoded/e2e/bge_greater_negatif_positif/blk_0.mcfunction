# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x1, -805306368
data modify storage computer:cpu x1 set value -805306368
# addi x1, x1, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:2047}
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x2, x0, 2046
data modify storage computer:cpu x2 set value 2046
# bge x1, x2, -12
execute store result score _rs1 alu run data get storage computer:cpu x1
execute store result score _rs2 alu run data get storage computer:cpu x2
data modify storage computer:cpu pc set value 16
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 0
return 1
