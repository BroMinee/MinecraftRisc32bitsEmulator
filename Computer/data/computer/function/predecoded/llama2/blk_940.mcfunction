# 2 instructions, from pc 940 to 944
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lw x15, 260(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},260]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:260}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 3464
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 948
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4408
return 1
