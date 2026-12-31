# 3 instructions, from pc 4108 to 4116
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# add x31, x12, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
# fsw f29, 352(x31)
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 352
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4116,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4116,rest:1}
# jal x0, -3100
data modify storage computer:cpu pc set value 1016
return 1
