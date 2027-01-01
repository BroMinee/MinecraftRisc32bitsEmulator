# 18 instructions, from pc 6200 to 6268
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# flw f19, 64(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:64}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6200,next:6204,rd:"f19",rest:17}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f19 set from storage computer:alu result
# flw f18, 68(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},68]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:68}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6204,next:6208,rd:"f18",rest:16}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f9, 72(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},72]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:72}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6208,next:6212,rd:"f9",rest:15}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f8, 76(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},76]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:76}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6212,next:6216,rd:"f8",rest:14}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f8 set from storage computer:alu result
# flw f31, 80(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},80]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:80}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6216,next:6220,rd:"f31",rest:13}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f31 set from storage computer:alu result
# flw f30, 84(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},84]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:84}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6220,next:6224,rd:"f30",rest:12}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f30 set from storage computer:alu result
# flw f29, 88(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},88]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:88}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6224,next:6228,rd:"f29",rest:11}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f29 set from storage computer:alu result
# flw f28, 92(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:92}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6228,next:6232,rd:"f28",rest:10}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f28 set from storage computer:alu result
# flw f17, 96(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},96]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:96}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6232,next:6236,rd:"f17",rest:9}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f17 set from storage computer:alu result
# flw f16, 100(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},100]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:100}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6236,next:6240,rd:"f16",rest:8}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f7, 104(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},104]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:104}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6240,next:6244,rd:"f7",rest:7}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f7 set from storage computer:alu result
# flw f6, 108(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},108]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:108}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6244,next:6248,rd:"f6",rest:6}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f5, 112(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},112]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:112}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6248,next:6252,rd:"f5",rest:5}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f5 set from storage computer:alu result
# flw f4, 116(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},116]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:116}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6252,next:6256,rd:"f4",rest:4}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f4 set from storage computer:alu result
# flw f3, 120(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},120]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:120}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6256,next:6260,rd:"f3",rest:3}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f3 set from storage computer:alu result
# flw f2, 124(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},124]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:124}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6260,next:6264,rd:"f2",rest:2}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f2 set from storage computer:alu result
# addi x17, x29, 0
data modify storage computer:cpu x17 set from storage computer:cpu x29
# addi x6, x10, 0
data modify storage computer:cpu x6 set from storage computer:cpu x10
data modify storage computer:cpu pc set value 6272
return 1
