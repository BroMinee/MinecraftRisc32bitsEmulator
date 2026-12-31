# 15 instructions, from pc 1992 to 2048
execute unless score _n_cycles Time matches 15.. run return fail
scoreboard players remove _n_cycles Time 15
scoreboard players add cycle stats 15
scoreboard players add pc_predecoded_hit alu 15
# lw x15, 8(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# flw f16, 0(x20)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x20
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1996,next:2000,rd:"f16",rest:13}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f7, 4(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:4}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2000,next:2004,rd:"f7",rest:12}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f7 set from storage computer:alu result
# div x15, x21, x15
data modify storage computer:cpu pc set value 2004
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# flw f6, 8(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:8}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2008,next:2012,rd:"f6",rest:10}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f5, 12(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:12}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2012,next:2016,rd:"f5",rest:9}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f5 set from storage computer:alu result
# flw f4, 16(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:16}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2016,next:2020,rd:"f4",rest:8}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f4 set from storage computer:alu result
# flw f3, 20(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:20}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2020,next:2024,rd:"f3",rest:7}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f3 set from storage computer:alu result
# flw f2, 24(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:24}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2024,next:2028,rd:"f2",rest:6}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f2 set from storage computer:alu result
# flw f1, 28(x20)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:28}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2028,next:2032,rd:"f1",rest:5}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x14, x24, 0
data modify storage computer:cpu x14 set from storage computer:cpu x24
# slli x15, x15, 3
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":268435456},8]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":268435456},"right":2},-2147483648]}]}
# add x15, x15, x22
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x22"}
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x27, x15, 2
data modify storage computer:cpu x27 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":536870912},"right":2},-2147483648]}]}
# add x15, x19, x27
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x27"}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2052
return 1
