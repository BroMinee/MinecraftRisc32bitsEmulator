# 15 instructions, from pc 2060 to 2116
execute unless score _n_cycles Time matches 15.. run return fail
scoreboard players remove _n_cycles Time 15
scoreboard players add cycle stats 15
scoreboard players add pc_predecoded_hit alu 15
# addi x15, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sh x15, -1086(x19)
data modify storage computer:cpu pc set value 2064
data modify storage computer:alu a set from storage computer:cpu x19
data modify storage computer:alu b set value -1086
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2068,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2068,rest:13}
# sh x15, -1088(x18)
data modify storage computer:cpu pc set value 2068
data modify storage computer:alu a set from storage computer:cpu x18
data modify storage computer:alu b set value -1088
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2072,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2072,rest:12}
# lw x15, 4(x2)
data modify storage computer:cpu pc set value 2072
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# addi x11, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x15, 0(x15)
data modify storage computer:cpu pc set value 2084
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x10, x11, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sb x0, -1090(x25)
data modify storage computer:cpu pc set value 2092
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1090
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2096,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2096,rest:6}
# andi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x15, x15, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# ori x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/ori
data modify storage computer:cpu x15 set from storage computer:alu result
# sh x0, -1094(x24)
data modify storage computer:cpu pc set value 2108
data modify storage computer:alu a set from storage computer:cpu x24
data modify storage computer:alu b set value -1094
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2112,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2112,rest:2}
# sb x15, -1089(x14)
data modify storage computer:cpu pc set value 2112
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value -1089
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2116,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2116,rest:1}
# jal x0, -1120
data modify storage computer:cpu pc set value 996
return 1
