# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x1, x0, 4
data modify storage computer:cpu x1 set value 4
# lw x2, 0(x1)
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu _mem_addr set from storage computer:cpu x1
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x2 set from storage computer:alu result
# lw x3, -4(x1)
data modify storage computer:cpu pc set value 8
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x1",imm:-4}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
# lw x4, 4(x1)
data modify storage computer:cpu pc set value 12
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x1",imm:4}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
