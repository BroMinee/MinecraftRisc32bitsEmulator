# 3 instructions, from pc 1564 to 1572
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x12, x0, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sh x12, -1086(x19)
data modify storage computer:cpu pc set value 1568
data modify storage computer:alu a set from storage computer:cpu x19
data modify storage computer:alu b set value -1086
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1572,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1572,rest:1}
# jal x0, -592
data modify storage computer:cpu pc set value 980
return 1
