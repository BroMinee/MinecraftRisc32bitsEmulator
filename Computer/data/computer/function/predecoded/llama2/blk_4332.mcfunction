# 5 instructions, from pc 4332 to 4348
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x23, x23, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x23",imm:1}
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x15, x0, 10
data modify storage computer:cpu x15 set value 10
# addi x27, x27, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:4}
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x24, x24, 6
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},6]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x24",imm:6}
data modify storage computer:cpu x24 set from storage computer:alu result
# beq x23, x15, 268
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4352
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4616
return 1
