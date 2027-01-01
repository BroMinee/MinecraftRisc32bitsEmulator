# 6 instructions, from pc 7944 to 7964
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x9, x9, -40
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},-40]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:-40}
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x15, x0, -320
data modify storage computer:cpu x15 set value -320
# addi x19, x19, 10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},10]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x19",imm:10}
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x20, x20, 10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},10]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:10}
data modify storage computer:cpu x20 set from storage computer:alu result
# addi x18, x18, 40
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},40]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x18",imm:40}
data modify storage computer:cpu x18 set from storage computer:alu result
# bne x9, x15, -108
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 7968
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 7856
return 1
