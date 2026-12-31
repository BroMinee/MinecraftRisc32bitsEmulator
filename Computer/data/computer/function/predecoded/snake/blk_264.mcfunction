# 4 instructions, from pc 264 to 276
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sh x0, -1052(x16)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},-1052]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x16",imm:-1052}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:268,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:268,rest:3}
# sh x24, -1046(x18)
data modify storage computer:cpu pc set value 268
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-1046]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-1046}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:272,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:272,rest:2}
# sh x23, -1048(x8)
data modify storage computer:cpu pc set value 272
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-1048]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:-1048}
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:276,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:276,rest:1}
# jal x1, 1712
data modify storage computer:cpu x1 set value 280
data modify storage computer:cpu pc set value 1988
return 1
