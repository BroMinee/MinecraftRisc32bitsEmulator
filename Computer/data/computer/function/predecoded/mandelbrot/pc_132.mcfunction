# flw f8, -1776(x21)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},-1776]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:-1776}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:132,next:136,rd:"f8",rest:0}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f8 set from storage computer:alu result
data modify storage computer:cpu pc set value 136
return 1
