# 16 instructions, from pc 3568 to 3628
execute unless score _n_cycles Time matches 16.. run return fail
scoreboard players remove _n_cycles Time 16
scoreboard players add cycle stats 16
scoreboard players add pc_predecoded_hit alu 16
# lw x17, 152(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 152
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# lw x15, 44(x2)
data modify storage computer:cpu pc set value 3572
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 44
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x13, 68(x2)
data modify storage computer:cpu pc set value 3576
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 68
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# mul x5, x17, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/mul
data modify storage computer:cpu x5 set from storage computer:alu result
# lw x14, 244(x2)
data modify storage computer:cpu pc set value 3584
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 244
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lw x29, 248(x2)
data modify storage computer:cpu pc set value 3588
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 248
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# lw x12, 224(x2)
data modify storage computer:cpu pc set value 3592
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 224
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# mul x15, x5, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
# add x11, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x11, x11, 2
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},"right":2},-2147483648]}]}
# add x30, x14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x30 set from storage computer:alu result
# add x29, x29, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x29 set from storage computer:alu result
# sw x30, 228(x2)
data modify storage computer:cpu pc set value 3616
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 228
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3620,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3620,rest:3}
# sw x29, 232(x2)
data modify storage computer:cpu pc set value 3620
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 232
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3624,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3624,rest:2}
# lw x13, 8(x2)
data modify storage computer:cpu pc set value 3624
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# bge x0, x25, 112
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3632
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3740
return 1
