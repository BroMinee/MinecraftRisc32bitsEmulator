# 12 instructions, from pc 2120 to 2164
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# lui x12, 8192
data modify storage computer:cpu x12 set value 8192
# lbu x15, -1092(x12)
data modify storage computer:cpu pc set value 2124
data modify storage computer:alu a set from storage computer:cpu x12
data modify storage computer:alu b set value -1092
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# lbu x13, -1091(x14)
data modify storage computer:cpu pc set value 2132
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value -1091
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x14, 268304384
data modify storage computer:cpu x14 set value 268304384
# sb x15, -1092(x12)
data modify storage computer:cpu pc set value 2148
data modify storage computer:alu a set from storage computer:cpu x12
data modify storage computer:alu b set value -1092
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2152,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2152,rest:4}
# sw x13, 0(x14)
data modify storage computer:cpu pc set value 2152
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2156,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2156,rest:3}
# sw x15, 28(x14)
data modify storage computer:cpu pc set value 2156
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2160,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2160,rest:2}
# addi x14, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# bltu x14, x15, 720
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2168
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2884
return 1
