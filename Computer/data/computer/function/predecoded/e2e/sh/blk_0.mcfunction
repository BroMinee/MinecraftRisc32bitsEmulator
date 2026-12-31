# 3 instructions, from pc 0 to 8
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x1, x0, 147
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 147
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# sh x1, 8(x0)
data modify storage computer:cpu pc set value 4
data modify storage computer:alu a set from storage computer:cpu x0
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:8,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:8,rest:1}
# lb x1, 31(x1)
data modify storage computer:cpu pc set value 8
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value 31
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
