# 5 instructions, from pc 2472 to 2488
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# fdiv.s f14, f14, f22
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f22"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f14",b:"f22",c:"f22",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# flw f10, -832(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-832]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-832}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2480,next:2484,rd:"f10",rest:2}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fadd.s f10, f14, f10
data modify storage computer:cpu pc set value 2484
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f14",b:"f10",c:"f10",rd:"f10"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 7196
data modify storage computer:cpu x1 set value 2492
data modify storage computer:cpu pc set value 9684
return 1
