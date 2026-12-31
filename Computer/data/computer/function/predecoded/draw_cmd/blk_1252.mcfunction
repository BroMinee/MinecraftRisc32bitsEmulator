# 21 instructions, from pc 1252 to 1332
execute unless score _n_cycles Time matches 21.. run return fail
scoreboard players remove _n_cycles Time 21
scoreboard players add cycle stats 21
scoreboard players add pc_predecoded_hit alu 21
# lui x17, 8192
data modify storage computer:cpu x17 set value 8192
# slli x28, x12, 2
data modify storage computer:cpu x28 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":536870912},"right":2},-2147483648]}]}
# slli x6, x13, 2
data modify storage computer:cpu x6 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},"right":2},-2147483648]}]}
# addi x13, x17, -572
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -572
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x2, x2, -160
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -160
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# add x17, x13, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
# add x12, x13, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x24, 120(x2)
data modify storage computer:cpu pc set value 1280
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 120
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1284,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1284,rest:13}
# sw x25, 116(x2)
data modify storage computer:cpu pc set value 1284
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 116
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1288,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1288,rest:12}
# lw x24, 0(x17)
data modify storage computer:cpu pc set value 1288
data modify storage computer:cpu _mem_addr set from storage computer:cpu x17
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
# lw x25, 0(x12)
data modify storage computer:cpu pc set value 1292
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
# slli x10, x10, 2
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":536870912},"right":2},-2147483648]}]}
# slli x29, x11, 2
data modify storage computer:cpu x29 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},"right":2},-2147483648]}]}
# add x17, x13, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
# add x11, x13, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x1, 156(x2)
data modify storage computer:cpu pc set value 1312
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 156
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1316,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1316,rest:5}
# sw x27, 108(x2)
data modify storage computer:cpu pc set value 1316
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 108
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1320,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1320,rest:4}
# lw x7, 0(x17)
data modify storage computer:cpu pc set value 1320
data modify storage computer:cpu _mem_addr set from storage computer:cpu x17
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x12, x25, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x17, 0(x11)
data modify storage computer:cpu pc set value 1328
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# blt x25, x24, 8
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 1336
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1340
return 1
