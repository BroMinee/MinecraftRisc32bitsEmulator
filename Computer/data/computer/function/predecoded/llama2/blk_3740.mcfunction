# 3 instructions, from pc 3740 to 3748
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x9, x9, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:4}
data modify storage computer:cpu x9 set from storage computer:alu result
# add x23, x23, x26
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x23",b:"x26"}
data modify storage computer:cpu x23 set from storage computer:alu result
# bne x24, x9, -52
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x9
data modify storage computer:cpu pc set value 3752
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3696
return 1
