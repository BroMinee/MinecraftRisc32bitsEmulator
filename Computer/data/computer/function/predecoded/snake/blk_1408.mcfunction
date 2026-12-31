# 3 instructions, from pc 1408 to 1416
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# lbu x15, -1050(x15)
data modify storage computer:cpu pc set value 1412
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1050]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-1050}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, -472
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1420
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 944
return 1
