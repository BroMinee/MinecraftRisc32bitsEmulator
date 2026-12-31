# 5 instructions, from pc 11644 to 11660
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lbu x13, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# and x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x15 set compute default integer computer:alu/and_regs
# addi x28, x0, 1
data modify storage computer:cpu x28 set value 1
# sb x13, 0(x10)
data modify storage computer:cpu pc set value 11656
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:11660,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:11660,rest:1}
# beq x15, x0, 36
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 11664
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11696
return 1
