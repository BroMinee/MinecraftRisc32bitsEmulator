# 2 instructions, from pc 1236 to 1240
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fsw f10, 0(x9)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1240,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1240,rest:1}
# blt x8, x21, -68
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 1244
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1172
return 1
