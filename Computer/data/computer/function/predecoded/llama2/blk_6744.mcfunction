# 7 instructions, from pc 6744 to 6768
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# add x12, x14, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x14, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sub x13, x14, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sub
data modify storage computer:cpu x13 set from storage computer:alu result
# sb x6, 0(x12)
data modify storage computer:cpu pc set value 6756
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6760,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6760,rest:3}
# add x13, x31, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x6, 0(x13)
data modify storage computer:cpu pc set value 6764
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# beq x6, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 6772
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6776
return 1
