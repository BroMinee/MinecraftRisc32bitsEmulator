# 4 instructions, from pc 264 to 276
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sh x0, -1052(x16)
data modify storage computer:alu a set from storage computer:cpu x16
data modify storage computer:alu b set value -1052
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:268,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:268,rest:3}
# sh x24, -1046(x18)
data modify storage computer:cpu pc set value 268
data modify storage computer:alu a set from storage computer:cpu x18
data modify storage computer:alu b set value -1046
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:272,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:272,rest:2}
# sh x23, -1048(x8)
data modify storage computer:cpu pc set value 272
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value -1048
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:276,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:276,rest:1}
# jal x1, 1712
data modify storage computer:cpu x1 set value 280
data modify storage computer:cpu pc set value 1988
return 1
