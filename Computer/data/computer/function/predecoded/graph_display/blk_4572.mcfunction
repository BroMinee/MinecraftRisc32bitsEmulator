# 2 instructions, from pc 4572 to 4576
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lbu x17, 1(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# bne x17, x7, 72
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x7
data modify storage computer:cpu pc set value 4580
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4648
return 1
