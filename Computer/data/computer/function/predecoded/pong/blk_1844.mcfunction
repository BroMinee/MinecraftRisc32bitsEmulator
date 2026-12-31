# 4 instructions, from pc 1844 to 1856
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x0, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 28
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sh x15, -1082(x21)
data modify storage computer:cpu pc set value 1848
data modify storage computer:alu a set from storage computer:cpu x21
data modify storage computer:alu b set value -1082
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1852,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1852,rest:2}
# sh x15, -1084(x20)
data modify storage computer:cpu pc set value 1852
data modify storage computer:alu a set from storage computer:cpu x20
data modify storage computer:alu b set value -1084
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1856,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1856,rest:1}
# addi x22, x0, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 1860
return 1
