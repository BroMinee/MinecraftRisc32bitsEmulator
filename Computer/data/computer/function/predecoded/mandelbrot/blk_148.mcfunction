# 19 instructions, from pc 148 to 220
execute unless score _n_cycles Time matches 19.. run return fail
scoreboard players remove _n_cycles Time 19
scoreboard players add cycle stats 19
scoreboard players add pc_predecoded_hit alu 19
# fcvt.s.w f26, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f26 set from storage computer:alu result
# flw f15, -1796(x25)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},-1796]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:-1796}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:152,next:156,rd:"f15",rest:17}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f19, -1792(x24)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},-1792]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x24",imm:-1792}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:156,next:160,rd:"f19",rest:16}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f19 set from storage computer:alu result
# slli x19, x20, 16
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":32768},"right":2},-2147483648]}]}
# fmadd f26, f26, f25, f15
data modify storage computer:cpu pc set value 164
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f25"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f26",b:"f25",c:"f15",rd:"f26"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f26 set from storage computer:alu result
# srli x19, x19, 16
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},"right":65536},"right":65536}
# addi x18, x0, 63
data modify storage computer:cpu x18 set value 63
# sub x18, x18, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x18",b:"x19"}
data modify storage computer:cpu x18 set from storage computer:alu result
# slli x18, x18, 16
data modify storage computer:cpu x18 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":32768},"right":2},-2147483648]}]}
# fmul.s f18, f26, f19
data modify storage computer:cpu pc set value 184
data modify storage computer:cpu f18 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"}]}
execute if data storage computer:cpu {f18:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f26",b:"f19",c:"f19",rd:"f18"}
execute if score error stats matches 1.. run return 1
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# fmul.s f9, f26, f26
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"}]}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f26",b:"f26",c:"f26",rd:"f9"}
execute if score error stats matches 1.. run return 1
# flw f21, -1800(x22)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},-1800]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x22",imm:-1800}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:196,next:200,rd:"f21",rest:6}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f21 set from storage computer:alu result
# flw f20, -1788(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1788]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-1788}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:200,next:204,rd:"f20",rest:5}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f20 set from storage computer:alu result
# fmul.s f18, f18, f26
data modify storage computer:cpu pc set value 204
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f18",b:"f26",c:"f26",rd:"f18"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f24, -1776(x21)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},-1776]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:-1776}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:208,next:212,rd:"f24",rest:3}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f24 set from storage computer:alu result
# srli x18, x18, 16
data modify storage computer:cpu x18 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":65536},"right":65536}
# addi x8, x0, 0
data modify storage computer:cpu x8 set value 0
# jal x0, 72
data modify storage computer:cpu pc set value 292
return 1
