# 27 instructions, from pc 156 to 260
execute unless score _n_cycles Time matches 27.. run return fail
scoreboard players remove _n_cycles Time 27
scoreboard players add cycle stats 27
scoreboard players add pc_predecoded_hit alu 27
# addi x14, x0, 44
data modify storage computer:cpu x14 set value 44
# sw x15, 88(x8)
data modify storage computer:cpu pc set value 160
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},88]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:88}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:164,rest:25}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:164,rest:25}
# sw x15, 92(x8)
data modify storage computer:cpu pc set value 164
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:92}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:168,rest:24}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:168,rest:24}
# sw x15, 104(x8)
data modify storage computer:cpu pc set value 168
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},104]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:104}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:172,rest:23}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:172,rest:23}
# sw x15, 120(x8)
data modify storage computer:cpu pc set value 172
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},120]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:120}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:176,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:176,rest:22}
# sw x15, 124(x8)
data modify storage computer:cpu pc set value 176
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},124]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:124}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:180,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:180,rest:21}
# sw x15, 132(x8)
data modify storage computer:cpu pc set value 180
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},132]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:132}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:184,rest:20}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:184,rest:20}
# sw x15, 136(x8)
data modify storage computer:cpu pc set value 184
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:136}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:188,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:188,rest:19}
# sw x15, 140(x8)
data modify storage computer:cpu pc set value 188
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},140]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:140}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:192,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:192,rest:18}
# sw x15, 144(x8)
data modify storage computer:cpu pc set value 192
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:144}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:196,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:196,rest:17}
# sw x15, 152(x8)
data modify storage computer:cpu pc set value 196
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},152]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:152}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:200,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:200,rest:16}
# sw x15, 156(x8)
data modify storage computer:cpu pc set value 200
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},156]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:156}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:204,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:204,rest:15}
# sw x18, 32(x8)
data modify storage computer:cpu pc set value 204
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},32]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:32}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:208,rest:14}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:208,rest:14}
# addi x15, x0, 32
data modify storage computer:cpu x15 set value 32
# sw x18, 44(x8)
data modify storage computer:cpu pc set value 212
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},44]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:44}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:216,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:216,rest:12}
# sw x11, 36(x8)
data modify storage computer:cpu pc set value 216
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},36]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:36}
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:220,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:220,rest:11}
# sw x11, 40(x8)
data modify storage computer:cpu pc set value 220
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},40]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:40}
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:224,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:224,rest:10}
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# sw x10, 48(x8)
data modify storage computer:cpu pc set value 228
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},48]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:48}
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:232,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:232,rest:8}
# sw x15, 28(x8)
data modify storage computer:cpu pc set value 232
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:28}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:236,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:236,rest:7}
# sw x14, 24(x8)
data modify storage computer:cpu pc set value 236
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:24}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:240,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:240,rest:6}
# sw x10, 60(x8)
data modify storage computer:cpu pc set value 240
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},60]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:60}
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:244,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:244,rest:5}
# sw x13, 20(x8)
data modify storage computer:cpu pc set value 244
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:20}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:248,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:248,rest:4}
# sw x9, 16(x8)
data modify storage computer:cpu pc set value 248
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:16}
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:252,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:252,rest:3}
# sw x12, 52(x8)
data modify storage computer:cpu pc set value 252
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},52]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:52}
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:256,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:256,rest:2}
# sw x12, 56(x8)
data modify storage computer:cpu pc set value 256
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},56]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:56}
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:260,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:260,rest:1}
# jal x1, 3988
data modify storage computer:cpu x1 set value 264
data modify storage computer:cpu pc set value 4248
return 1
