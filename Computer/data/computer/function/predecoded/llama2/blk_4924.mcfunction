# 22 instructions, from pc 4924 to 5008
execute unless score _n_cycles Time matches 22.. run return fail
scoreboard players remove _n_cycles Time 22
scoreboard players add cycle stats 22
scoreboard players add pc_predecoded_hit alu 22
# flw f20, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4924,next:4928,rd:"f20",rest:21}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f20 set from storage computer:alu result
# flw f19, 4(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:4}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4928,next:4932,rd:"f19",rest:20}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f19 set from storage computer:alu result
# flw f18, 8(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:8}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4932,next:4936,rd:"f18",rest:19}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f9, 12(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:12}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4936,next:4940,rd:"f9",rest:18}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f8, 16(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:16}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4940,next:4944,rd:"f8",rest:17}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f8 set from storage computer:alu result
# flw f31, 20(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:20}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4944,next:4948,rd:"f31",rest:16}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f31 set from storage computer:alu result
# flw f30, 24(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:24}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4948,next:4952,rd:"f30",rest:15}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f30 set from storage computer:alu result
# flw f29, 28(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:28}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4952,next:4956,rd:"f29",rest:14}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f29 set from storage computer:alu result
# flw f28, 32(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},32]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:32}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4956,next:4960,rd:"f28",rest:13}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f28 set from storage computer:alu result
# flw f17, 36(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},36]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:36}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4960,next:4964,rd:"f17",rest:12}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f17 set from storage computer:alu result
# flw f16, 40(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},40]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:40}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4964,next:4968,rd:"f16",rest:11}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f7, 44(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},44]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:44}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4968,next:4972,rd:"f7",rest:10}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f7 set from storage computer:alu result
# flw f6, 48(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},48]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:48}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4972,next:4976,rd:"f6",rest:9}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f5, 52(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},52]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:52}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4976,next:4980,rd:"f5",rest:8}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f5 set from storage computer:alu result
# flw f4, 56(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},56]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:56}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4980,next:4984,rd:"f4",rest:7}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f4 set from storage computer:alu result
# flw f3, 60(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},60]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:60}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4984,next:4988,rd:"f3",rest:6}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fmv.w.x f2, x0
data modify storage computer:cpu pc set value 4988
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# slli x15, x14, 2
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":536870912},"right":2},-2147483648]}]}
# fsw f25, 56(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},56]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:56}
data modify storage computer:cpu rs2_val set from storage computer:cpu f25
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5000,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5000,rest:3}
# add x28, x10, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x15"}
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x6, x10, 0
data modify storage computer:cpu x6 set from storage computer:cpu x10
# addi x17, x12, 0
data modify storage computer:cpu x17 set from storage computer:cpu x12
data modify storage computer:cpu pc set value 5012
return 1
