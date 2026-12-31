# 4 instructions, from pc 1844 to 1856
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x0, 28
data modify storage computer:cpu x15 set value 28
# sh x15, -1082(x21)
data modify storage computer:cpu pc set value 1848
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},-1082]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:-1082}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1852,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1852,rest:2}
# sh x15, -1084(x20)
data modify storage computer:cpu pc set value 1852
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},-1084]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:-1084}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1856,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1856,rest:1}
# addi x22, x0, 64
data modify storage computer:cpu x22 set value 64
data modify storage computer:cpu pc set value 1860
return 1
