# 2 instructions, from pc 11656 to 11660
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# add x15, x13, x6
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x6"}
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x13, x17, 108
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 11664
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11768
return 1
