# 13 instructions, from pc 4412 to 4460
execute unless score _n_cycles Time matches 13.. run return fail
scoreboard players remove _n_cycles Time 13
scoreboard players add cycle stats 13
scoreboard players add pc_predecoded_hit alu 13
# slli x14, x11, 2
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},"right":2},-2147483648]}]}
# add x14, x12, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x0, 64(x14)
data modify storage computer:cpu pc set value 4424
data modify storage computer:alu a set from storage computer:cpu x14
data modify storage computer:alu b set value 64
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4428,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4428,rest:9}
# add x14, x12, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x13, 0(x14)
data modify storage computer:cpu pc set value 4432
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4436,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4436,rest:7}
# addi x11, x11, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x5, x6, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x13, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x16, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# beq x5, x28, 8
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 4464
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4468
return 1
