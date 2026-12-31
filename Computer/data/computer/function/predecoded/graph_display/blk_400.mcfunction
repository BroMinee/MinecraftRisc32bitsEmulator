# 2 instructions, from pc 400 to 404
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sb x31, -948(x26)
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value -948
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:404,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:404,rest:1}
# beq x16, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x16
data modify storage computer:cpu pc set value 408
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 416
return 1
