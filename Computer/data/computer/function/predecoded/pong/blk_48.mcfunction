# 30 instructions, from pc 48 to 164
execute unless score _n_cycles Time matches 30.. run return fail
scoreboard players remove _n_cycles Time 30
scoreboard players add cycle stats 30
scoreboard players add pc_predecoded_hit alu 30
# lui x12, 8192
data modify storage computer:cpu x12 set value 8192
# sb x0, -1091(x12)
data modify storage computer:cpu pc set value 52
data modify storage computer:alu a set from storage computer:cpu x12
data modify storage computer:alu b set value -1091
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:56,rest:28}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:56,rest:28}
# lui x12, 8192
data modify storage computer:cpu x12 set value 8192
# sb x0, -1092(x12)
data modify storage computer:cpu pc set value 60
data modify storage computer:alu a set from storage computer:cpu x12
data modify storage computer:alu b set value -1092
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:64,rest:26}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:64,rest:26}
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# lui x12, 8192
data modify storage computer:cpu x12 set value 8192
# sb x0, -1096(x12)
data modify storage computer:cpu pc set value 72
data modify storage computer:alu a set from storage computer:cpu x12
data modify storage computer:alu b set value -1096
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:76,rest:23}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:76,rest:23}
# addi x15, x15, 512
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 512
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x15, 0(x15)
data modify storage computer:cpu pc set value 80
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x19, 8192
data modify storage computer:cpu x19 set value 8192
# andi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x18, 8192
data modify storage computer:cpu x18 set value 8192
# addi x15, x15, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x0, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 28
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# lui x21, 8192
data modify storage computer:cpu x21 set value 8192
# lui x20, 8192
data modify storage computer:cpu x20 set value 8192
# sh x14, -1086(x19)
data modify storage computer:cpu pc set value 116
data modify storage computer:alu a set from storage computer:cpu x19
data modify storage computer:alu b set value -1086
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:120,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:120,rest:12}
# sh x14, -1088(x18)
data modify storage computer:cpu pc set value 120
data modify storage computer:alu a set from storage computer:cpu x18
data modify storage computer:alu b set value -1088
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:124,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:124,rest:11}
# lui x25, 8192
data modify storage computer:cpu x25 set value 8192
# ori x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/ori
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# lui x24, 8192
data modify storage computer:cpu x24 set value 8192
# sh x13, -1082(x21)
data modify storage computer:cpu pc set value 140
data modify storage computer:alu a set from storage computer:cpu x21
data modify storage computer:alu b set value -1082
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:144,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:144,rest:6}
# sh x13, -1084(x20)
data modify storage computer:cpu pc set value 144
data modify storage computer:alu a set from storage computer:cpu x20
data modify storage computer:alu b set value -1084
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:148,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:148,rest:5}
# sb x15, -1089(x14)
data modify storage computer:cpu pc set value 148
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value -1089
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:152,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:152,rest:4}
# sb x0, -1090(x25)
data modify storage computer:cpu pc set value 152
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1090
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:156,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:156,rest:3}
# sh x0, -1094(x24)
data modify storage computer:cpu pc set value 156
data modify storage computer:alu a set from storage computer:cpu x24
data modify storage computer:alu b set value -1094
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:160,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:160,rest:2}
# addi x8, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x9, x0, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 168
return 1
