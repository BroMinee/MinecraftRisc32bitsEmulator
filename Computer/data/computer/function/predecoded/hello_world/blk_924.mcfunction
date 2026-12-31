# 15 instructions, from pc 924 to 980
execute unless score _n_cycles Time matches 15.. run return fail
scoreboard players remove _n_cycles Time 15
scoreboard players add cycle stats 15
scoreboard players add pc_predecoded_hit alu 15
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
# addi x13, x0, 1992
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1992
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x19, 0(x2)
data modify storage computer:cpu pc set value 944
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:948,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:948,rest:9}
# srli x17, x17, 16
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":65536},"right":65536}
# add x13, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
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
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# lui x16, 268369920
data modify storage computer:cpu x16 set value 268369920
data modify storage computer:cpu pc set value 984
return 1
