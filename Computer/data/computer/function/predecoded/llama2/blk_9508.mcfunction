# 4 instructions, from pc 9508 to 9520
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sb x11, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:9512,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:9512,rest:3}
# andi x14, x14, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x6, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# beq x14, x0, 28
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 9524
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 9548
return 1
