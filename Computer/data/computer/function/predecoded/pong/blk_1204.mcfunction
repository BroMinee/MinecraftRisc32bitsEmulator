# 3 instructions, from pc 1204 to 1212
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x10, x0, 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 60
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sh x10, -1086(x19)
data modify storage computer:cpu pc set value 1208
data modify storage computer:alu a set from storage computer:cpu x19
data modify storage computer:alu b set value -1086
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1212,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1212,rest:1}
# jal x0, -216
data modify storage computer:cpu pc set value 996
return 1
