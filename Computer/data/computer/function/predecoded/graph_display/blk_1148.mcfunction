# 11 instructions, from pc 1148 to 1188
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1520(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1520]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1520}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1152,next:1156,rd:"f14",rest:9}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f18, 1444(x23)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},1444]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x23",imm:1444}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1156,next:1160,rd:"f18",rest:8}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f18 set from storage computer:alu result
# addi x20, x0, 0
data modify storage computer:cpu x20 set value 0
# fnmsub f8, f15, f14, f11
data modify storage computer:cpu pc set value 1164
data modify storage computer:cpu f8 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}]}
execute if data storage computer:cpu {f8:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f15",b:"f14",c:"f11",rd:"f8"}
execute if score error stats matches 1.. run return 1
# fmadd f19, f15, f14, f12
data modify storage computer:cpu pc set value 1168
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f14",c:"f12",rd:"f19"}
execute if score error stats matches 1.. run return 1
# addi x21, x0, -1
data modify storage computer:cpu x21 set value -1
# addi x22, x0, 63
data modify storage computer:cpu x22 set value 63
# addi x23, x0, 64
data modify storage computer:cpu x23 set value 64
# fsub.s f9, f19, f8
data modify storage computer:cpu pc set value 1184
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f19"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f19",b:"f8",c:"f8",rd:"f9"}
execute if score error stats matches 1.. run return 1
# jal x0, 68
data modify storage computer:cpu pc set value 1256
return 1
