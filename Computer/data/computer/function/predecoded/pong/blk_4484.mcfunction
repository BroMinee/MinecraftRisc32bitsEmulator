# 6 instructions, from pc 4484 to 4504
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lw x14, 0(x2)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# lw x30, 0(x14)
data modify storage computer:cpu pc set value 4492
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x14, x14, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x14, 0(x2)
data modify storage computer:cpu pc set value 4500
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4504,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4504,rest:1}
# bgeu x13, x30, 1116
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 4508
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5620
return 1
