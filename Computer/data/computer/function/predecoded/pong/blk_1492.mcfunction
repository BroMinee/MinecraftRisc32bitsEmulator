# 7 instructions, from pc 1492 to 1516
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# sub x14, x0, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sub
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x14, -1090(x25)
data modify storage computer:cpu pc set value 1496
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1090
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1500,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1500,rest:5}
# addi x14, x10, -2
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value -2
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sltiu x14, x14, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
# srli x11, x13, 31
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},"right":2},"right":2}
# and x14, x14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/and
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, -572
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1520
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 944
return 1
