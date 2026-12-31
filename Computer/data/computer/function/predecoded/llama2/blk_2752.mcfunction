# 3 instructions, from pc 2752 to 2760
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x28, x26, 0
data modify storage computer:cpu x28 set from storage computer:cpu x26
# add x30, x19, x26
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x26"}
data modify storage computer:cpu x30 set from storage computer:alu result
# bge x0, x22, 1300
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2764
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4060
return 1
