# 22 instructions, from pc 0 to 84
execute unless score _n_cycles Time matches 22.. run return fail
scoreboard players remove _n_cycles Time 22
scoreboard players add cycle stats 22
scoreboard players add pc_predecoded_hit alu 22
# addi x2, x2, -32
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -32
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x5, x0, 1976
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1976
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# sw x9, 24(x2)
data modify storage computer:cpu pc set value 8
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:12,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:12,rest:19}
# lui x10, 65536
data modify storage computer:cpu x10 set value 65536
# sw x8, 28(x2)
data modify storage computer:cpu pc set value 16
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:20,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:20,rest:17}
# sw x18, 20(x2)
data modify storage computer:cpu pc set value 20
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:24,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:24,rest:16}
# sw x19, 16(x2)
data modify storage computer:cpu pc set value 24
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:28,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:28,rest:15}
# addi x28, x5, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# sw x20, 12(x2)
data modify storage computer:cpu pc set value 32
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:36,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:36,rest:13}
# sw x21, 8(x2)
data modify storage computer:cpu pc set value 36
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:40,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:40,rest:12}
# addi x5, x5, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 15
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x9, x0, 1992
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1992
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x10, -256
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value -256
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x30, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x31, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x15, x0, 72
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 72
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x7, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x19, x0, 58
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 58
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x18, x0, 57
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 57
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# addi x8, x0, 94
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 94
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# lui x16, 268369920
data modify storage computer:cpu x16 set value 268369920
# addi x29, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 88
return 1
