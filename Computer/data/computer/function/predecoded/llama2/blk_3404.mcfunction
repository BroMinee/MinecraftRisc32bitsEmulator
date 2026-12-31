# 3 instructions, from pc 3404 to 3412
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x8, x8, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:4}
data modify storage computer:cpu x8 set from storage computer:alu result
# bne x18, x15, -28
execute store result score _rs1 alu run data get storage computer:cpu x18
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3416
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3384
return 1
