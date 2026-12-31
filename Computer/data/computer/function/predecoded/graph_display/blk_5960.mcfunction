# 6 instructions, from pc 5960 to 5980
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lbu x5, 1(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x31, x10, 0
data modify storage computer:cpu x31 set from storage computer:cpu x10
# addi x11, x14, 0
data modify storage computer:cpu x11 set from storage computer:cpu x14
# addi x15, x8, 0
data modify storage computer:cpu x15 set from storage computer:cpu x8
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# beq x5, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 5984
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5988
return 1
