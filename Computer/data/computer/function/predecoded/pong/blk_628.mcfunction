# 2 instructions, from pc 628 to 632
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sh x15, -1084(x20)
data modify storage computer:alu a set from storage computer:cpu x20
data modify storage computer:alu b set value -1084
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:632,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:632,rest:1}
# blt x14, x11, 584
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 636
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1216
return 1
