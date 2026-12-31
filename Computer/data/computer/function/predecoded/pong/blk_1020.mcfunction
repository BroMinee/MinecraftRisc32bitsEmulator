# 3 instructions, from pc 1020 to 1028
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# lbu x15, -1096(x15)
data modify storage computer:cpu pc set value 1024
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1096]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-1096}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 1504
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1032
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2532
return 1
