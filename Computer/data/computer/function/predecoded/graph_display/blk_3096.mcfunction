# 8 instructions, from pc 3096 to 3124
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# flw f31, 1508(x25)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},1508]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:1508}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:3096,next:3100,rd:"f31",rest:7}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f31 set from storage computer:alu result
# flw f15, 1408(x27)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1408]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x27",imm:1408}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:3100,next:3104,rd:"f15",rest:6}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f14, 1428(x30)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1428]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:1428}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:3104,next:3108,rd:"f14",rest:5}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmadd f30, f29, f31, f30
data modify storage computer:cpu pc set value 3108
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f29",b:"f31",c:"f30",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# addi x29, x0, 1
data modify storage computer:cpu x29 set value 1
# fsgnj.s f29, f14, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fsgnj.s
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x31, x0, 21
data modify storage computer:cpu x31 set value 21
# fmul.s f30, f30, f15
data modify storage computer:cpu pc set value 3124
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f30",b:"f15",c:"f15",rd:"f30"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3128
return 1
