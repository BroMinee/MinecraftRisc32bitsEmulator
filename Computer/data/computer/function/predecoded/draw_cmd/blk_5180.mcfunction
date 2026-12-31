# 30 instructions, from pc 5180 to 5296
execute unless score _n_cycles Time matches 30.. run return fail
scoreboard players remove _n_cycles Time 30
scoreboard players add cycle stats 30
scoreboard players add pc_predecoded_hit alu 30
# slli x13, x13, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":32768},"right":2},-2147483648]}]}
# addi x2, x2, -48
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -48
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# or x13, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/or
data modify storage computer:cpu x13 set from storage computer:alu result
# slli x14, x14, 8
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":8388608},256]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":8388608},"right":2},-2147483648]}]}
# sw x24, 12(x2)
data modify storage computer:cpu pc set value 5196
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5200,rest:25}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5200,rest:25}
# or x13, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/or
data modify storage computer:cpu x13 set from storage computer:alu result
# lui x15, -16777216
data modify storage computer:cpu x15 set value -16777216
# lui x24, 8192
data modify storage computer:cpu x24 set value 8192
# sw x19, 32(x2)
data modify storage computer:cpu pc set value 5212
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5216,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5216,rest:21}
# sw x20, 28(x2)
data modify storage computer:cpu pc set value 5216
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5220,rest:20}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5220,rest:20}
# sw x21, 24(x2)
data modify storage computer:cpu pc set value 5220
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5224,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5224,rest:19}
# sw x22, 20(x2)
data modify storage computer:cpu pc set value 5224
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5228,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5228,rest:18}
# sw x23, 16(x2)
data modify storage computer:cpu pc set value 5228
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5232,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5232,rest:17}
# sw x25, 8(x2)
data modify storage computer:cpu pc set value 5232
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5236,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5236,rest:16}
# sw x26, 4(x2)
data modify storage computer:cpu pc set value 5236
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5240,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5240,rest:15}
# sw x8, 44(x2)
data modify storage computer:cpu pc set value 5240
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 44
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5244,rest:14}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5244,rest:14}
# sw x9, 40(x2)
data modify storage computer:cpu pc set value 5244
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 40
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5248,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5248,rest:13}
# sw x18, 36(x2)
data modify storage computer:cpu pc set value 5248
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 36
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5252,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5252,rest:12}
# sw x27, 0(x2)
data modify storage computer:cpu pc set value 5252
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5256,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5256,rest:11}
# addi x20, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# addi x19, x11, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# or x16, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/or
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x28, x12, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x24, x24, -1716
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value -1716
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x22, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x25, x0, 57
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 57
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
# addi x26, x0, 58
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 58
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# addi x23, x0, 94
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 94
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x21, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# lui x17, 268369920
data modify storage computer:cpu x17 set value 268369920
data modify storage computer:cpu pc set value 5300
return 1
