# 32 instructions, from pc 16 to 140
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# auipc x6, 0
data modify storage computer:cpu x6 set value 16
# addi x7, x0, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 42
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
# slti x28, x7, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 100
function computer:instruction/slti
data modify storage computer:cpu x28 set from storage computer:alu result
# sltiu x29, x7, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 100
function computer:instruction/sltiu
data modify storage computer:cpu x29 set from storage computer:alu result
# xori x30, x7, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 255
function computer:instruction/xori
data modify storage computer:cpu x30 set from storage computer:alu result
# ori x31, x7, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 15
function computer:instruction/ori
data modify storage computer:cpu x31 set from storage computer:alu result
# andi x10, x7, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 15
function computer:instruction/andi
data modify storage computer:cpu x10 set from storage computer:alu result
# slli x11, x7, 2
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"},"right":536870912},"right":2},-2147483648]}]}
# srli x12, x11, 1
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":1073741824},"right":2},-1073741824]}]}
# srai x13, x11, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":2}
# add x14, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# sub x15, x14, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/sub
data modify storage computer:cpu x15 set from storage computer:alu result
# sll x16, x7, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sll
data modify storage computer:cpu x16 set from storage computer:alu result
# slt x17, x7, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/slt
data modify storage computer:cpu x17 set from storage computer:alu result
# sltu x9, x7, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sltu
data modify storage computer:cpu x9 set from storage computer:alu result
# xor x18, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/xor
data modify storage computer:cpu x18 set from storage computer:alu result
# srl x19, x14, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/srl
data modify storage computer:cpu x19 set from storage computer:alu result
# sra x20, x14, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sra
data modify storage computer:cpu x20 set from storage computer:alu result
# or x21, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/or
data modify storage computer:cpu x21 set from storage computer:alu result
# and x22, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/and
data modify storage computer:cpu x22 set from storage computer:alu result
# mul x23, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mul
data modify storage computer:cpu x23 set from storage computer:alu result
# mulh x24, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulh
data modify storage computer:cpu x24 set from storage computer:alu result
# mulhsu x25, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulhsu
data modify storage computer:cpu x25 set from storage computer:alu result
# mulhu x26, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulhu
data modify storage computer:cpu x26 set from storage computer:alu result
# div x27, x14, x7
data modify storage computer:cpu pc set value 112
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# divu x28, x14, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/divu
data modify storage computer:cpu x28 set from storage computer:alu result
# rem x29, x14, x7
data modify storage computer:cpu pc set value 120
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# remu x30, x14, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/remu
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x31, x2, -32
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -32
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# sw x14, 0(x31)
data modify storage computer:cpu pc set value 132
data modify storage computer:cpu _mem_addr set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:136,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:136,rest:2}
# sh x7, 4(x31)
data modify storage computer:cpu pc set value 136
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:140,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:140,rest:1}
# sb x7, 6(x31)
data modify storage computer:cpu pc set value 140
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 6
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 144
return 1
