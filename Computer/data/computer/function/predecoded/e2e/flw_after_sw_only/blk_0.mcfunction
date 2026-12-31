# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x1, 1069547520
data modify storage computer:cpu x1 set value 1069547520
# addi x2, x0, 256
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 256
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# sw x1, 0(x2)
data modify storage computer:cpu pc set value 8
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:12,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:12,rest:1}
# flw f0, 0(x2)
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
