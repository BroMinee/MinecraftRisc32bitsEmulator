# 2 instructions, from pc 8220 to 8224
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x15, 89(x25)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},89]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:89}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 8228
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8288
return 1
