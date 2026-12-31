# 4 instructions, from pc 9608 to 9620
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# add x14, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x11, 0(x14)
data modify storage computer:cpu pc set value 9612
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:9616,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:9616,rest:2}
# addi x14, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# bgeu x14, x12, 92
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 9624
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9712
return 1
