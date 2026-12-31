# 4 instructions, from pc 536 to 548
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x25, 256
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 256
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x15, 12(x2)
data modify storage computer:cpu pc set value 540
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:544,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:544,rest:2}
# addi x24, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x23, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 552
return 1
