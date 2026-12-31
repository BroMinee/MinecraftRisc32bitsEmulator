# 7 instructions, from pc 9276 to 9300
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# add x15, x28, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# add x14, x11, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x16, 0(x14)
data modify storage computer:cpu pc set value 9284
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# add x13, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x16, 0(x13)
data modify storage computer:cpu pc set value 9296
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:9300,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:9300,rest:1}
# bgeu x14, x12, 172
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 9304
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9472
return 1
