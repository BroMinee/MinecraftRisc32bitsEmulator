# 10 instructions, from pc 2012 to 2048
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# lbu x31, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
# add x6, x15, x5
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/add
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x14, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x12, x15, -251
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -251
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sltu x12, x0, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sltu
data modify storage computer:cpu x12 set from storage computer:alu result
# sltu x13, x14, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/sltu
data modify storage computer:cpu x13 set from storage computer:alu result
# sb x31, 0(x6)
data modify storage computer:cpu pc set value 2040
data modify storage computer:cpu _mem_addr set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2044,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2044,rest:2}
# and x13, x13, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/and
data modify storage computer:cpu x13 set from storage computer:alu result
# bne x13, x0, -36
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 2052
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2012
return 1
