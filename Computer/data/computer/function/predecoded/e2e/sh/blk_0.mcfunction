# 3 instructions, from pc 0 to 8
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x1, x0, 147
data modify storage computer:cpu x1 set value 147
# sh x1, 8(x0)
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu _mem_addr set value 8
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:8,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:8,rest:1}
# lb x1, 31(x1)
data modify storage computer:cpu pc set value 8
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},31]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x1",imm:31}
function computer:instruction/fast/lb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
