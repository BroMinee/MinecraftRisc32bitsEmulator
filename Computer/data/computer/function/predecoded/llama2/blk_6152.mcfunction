# 4 instructions, from pc 6152 to 6164
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1748(x15)
data modify storage computer:cpu pc set value 6156
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1748]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1748}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# jal x0, -444
data modify storage computer:cpu pc set value 5720
return 1
