# 7 instructions, from pc 10772 to 10796
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lbu x13, 0(x26)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x14, 0(x25)
data modify storage computer:cpu pc set value 10776
data modify storage computer:cpu _mem_addr set from storage computer:cpu x25
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x15, x15, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 2
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x13, 0(x25)
data modify storage computer:cpu pc set value 10784
data modify storage computer:cpu _mem_addr set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10788,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10788,rest:3}
# sb x14, 0(x26)
data modify storage computer:cpu pc set value 10788
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10792,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10792,rest:2}
# addi x31, x0, 1
data modify storage computer:cpu x31 set value 1
# beq x15, x0, 52
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10800
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10848
return 1
