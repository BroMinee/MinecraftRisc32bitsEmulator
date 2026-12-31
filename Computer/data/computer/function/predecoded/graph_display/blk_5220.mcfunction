# 3 instructions, from pc 5220 to 5228
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x5, 3(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},3]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:3}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x17, x0, 40
data modify storage computer:cpu x17 set value 40
# bne x5, x17, -580
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 5232
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4648
return 1
