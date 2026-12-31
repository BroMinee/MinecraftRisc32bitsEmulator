# 3 instructions, from pc 1856 to 1864
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x0, 3
data modify storage computer:cpu x15 set value 3
# lui x13, 16384
data modify storage computer:cpu x13 set value 16384
# sb x15, -1049(x13)
data modify storage computer:cpu pc set value 1864
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-1049]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:-1049}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1868
return 1
