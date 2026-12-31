# 18 instructions, from pc 4792 to 4860
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# lui x12, -16777216
data modify storage computer:cpu x12 set value -16777216
# sltiu x18, x31, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x18 set from storage computer:alu result
# sltiu x9, x30, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x9 set from storage computer:alu result
# sltiu x8, x29, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x8 set from storage computer:alu result
# sltiu x7, x28, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x7 set from storage computer:alu result
# sltiu x5, x6, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x14, x14, -1716
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-1716]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:-1716}
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x19, 0(x2)
data modify storage computer:cpu pc set value 4820
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4824,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4824,rest:10}
# srli x17, x17, 16
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":65536},"right":65536}
# or x13, x13, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
data modify storage computer:cpu x13 set compute default integer computer:alu/or_regs
# add x14, x14, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x14",b:"x15"}
data modify storage computer:cpu x14 set from storage computer:alu result
# xori x18, x18, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x18 set from storage computer:alu result
# xori x9, x9, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x9 set from storage computer:alu result
# xori x8, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x8 set from storage computer:alu result
# xori x7, x7, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x7 set from storage computer:alu result
# xori x5, x5, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x19, x0, 63
data modify storage computer:cpu x19 set value 63
# lui x16, 268369920
data modify storage computer:cpu x16 set value 268369920
data modify storage computer:cpu pc set value 4864
return 1
