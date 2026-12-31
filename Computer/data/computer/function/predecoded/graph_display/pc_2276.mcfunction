# flw f24, 1476(x29)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},1476]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x29",imm:1476}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:2276,next:2280,rd:"f24",rest:0}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f24 set from storage computer:alu result
data modify storage computer:cpu pc set value 2280
return 1
