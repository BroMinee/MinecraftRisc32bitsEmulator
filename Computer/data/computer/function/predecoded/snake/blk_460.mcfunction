# 9 instructions, from pc 460 to 492
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# sw x0, 28(x15)
data modify storage computer:cpu pc set value 464
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:468,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:468,rest:7}
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# sw x0, 24(x15)
data modify storage computer:cpu pc set value 472
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:476,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:476,rest:5}
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# sw x0, 20(x15)
data modify storage computer:cpu pc set value 480
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:484,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:484,rest:3}
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# sw x0, 16(x15)
data modify storage computer:cpu pc set value 488
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:492,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:492,rest:1}
# jal x1, 1488
data modify storage computer:cpu x1 set value 496
data modify storage computer:cpu pc set value 1980
return 1
