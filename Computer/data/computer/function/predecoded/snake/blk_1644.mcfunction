# 12 instructions, from pc 1644 to 1688
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# lui x8, 16384
data modify storage computer:cpu x8 set value 16384
# lhu x10, -1052(x8)
data modify storage computer:cpu pc set value 1648
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value -1052
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# addi x15, x15, -1435
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1435
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x14, 1919901696
data modify storage computer:cpu x14 set value 1919901696
# addi x14, x14, 851
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 851
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sh x15, 28(x2)
data modify storage computer:cpu pc set value 1668
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1672,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1672,rest:5}
# addi x11, x2, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x15, x0, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 32
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x14, 24(x2)
data modify storage computer:cpu pc set value 1680
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1684,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1684,rest:2}
# sb x15, 30(x2)
data modify storage computer:cpu pc set value 1684
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 30
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1688,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1688,rest:1}
# jal x1, 3164
data modify storage computer:cpu x1 set value 1692
data modify storage computer:cpu pc set value 4852
return 1
