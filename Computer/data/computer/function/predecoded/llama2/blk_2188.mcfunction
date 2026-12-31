# 20 instructions, from pc 2188 to 2264
execute unless score _n_cycles Time matches 20.. run return fail
scoreboard players remove _n_cycles Time 20
scoreboard players add cycle stats 20
scoreboard players add pc_predecoded_hit alu 20
# flw f15, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2188,next:2192,rd:"f15",rest:19}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f28, 0(x15)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2192,next:2196,rd:"f28",rest:18}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f28 set from storage computer:alu result
# flw f17, 4(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:4}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2196,next:2200,rd:"f17",rest:17}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f17 set from storage computer:alu result
# flw f16, 8(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:8}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2200,next:2204,rd:"f16",rest:16}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f7, 12(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:12}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2204,next:2208,rd:"f7",rest:15}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f7 set from storage computer:alu result
# flw f6, 16(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:16}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2208,next:2212,rd:"f6",rest:14}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f5, 20(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:20}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2212,next:2216,rd:"f5",rest:13}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f5 set from storage computer:alu result
# flw f4, 24(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:24}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2216,next:2220,rd:"f4",rest:12}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f4 set from storage computer:alu result
# flw f3, 28(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:28}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2220,next:2224,rd:"f3",rest:11}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f3 set from storage computer:alu result
# addi x14, x14, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:4}
data modify storage computer:cpu x14 set from storage computer:alu result
# fmadd f2, f15, f28, f2
data modify storage computer:cpu pc set value 2228
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f28"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f28",c:"f2",rd:"f2"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f1, f15, f17, f1
data modify storage computer:cpu pc set value 2232
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f17"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f17",c:"f1",rd:"f1"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmadd f0, f15, f16, f0
data modify storage computer:cpu pc set value 2236
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f16"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f16",c:"f0",rd:"f0"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fmadd f10, f15, f7, f10
data modify storage computer:cpu pc set value 2240
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f7"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f7",c:"f10",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fmadd f11, f15, f6, f11
data modify storage computer:cpu pc set value 2244
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f6"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f6",c:"f11",rd:"f11"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fmadd f12, f15, f5, f12
data modify storage computer:cpu pc set value 2248
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f5"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f5",c:"f12",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fmadd f13, f15, f4, f13
data modify storage computer:cpu pc set value 2252
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f4",c:"f13",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmadd f14, f15, f3, f14
data modify storage computer:cpu pc set value 2256
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f3",c:"f14",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# add x15, x15, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x8"}
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x23, x14, -76
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2268
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2188
return 1
