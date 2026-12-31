# 3 instructions, from pc 4316 to 4324
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# flw f13, 1412(x13)
data modify storage computer:cpu pc set value 4320
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},1412]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:1412}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmv.w.x f15, x0
data modify storage computer:cpu pc set value 4324
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 4328
return 1
