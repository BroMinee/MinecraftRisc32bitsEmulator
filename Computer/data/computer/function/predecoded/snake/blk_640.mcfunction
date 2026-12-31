# 2 instructions, from pc 640 to 644
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lhu x13, -1046(x18)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-1046]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-1046}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# beq x26, x23, 428
execute store result score _rs1 alu run data get storage computer:cpu x26
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 648
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1072
return 1
