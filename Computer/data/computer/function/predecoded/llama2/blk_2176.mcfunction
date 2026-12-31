# 3 instructions, from pc 2176 to 2184
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x22, x22, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x22",imm:4}
data modify storage computer:cpu x22 set from storage computer:alu result
# add x21, x21, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x25"}
data modify storage computer:cpu x21 set from storage computer:alu result
# bne x24, x22, -52
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2188
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2132
return 1
