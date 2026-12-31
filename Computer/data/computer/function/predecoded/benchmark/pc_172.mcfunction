# flw f2, 8(x5)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x5",imm:8}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:172,next:176,rd:"f2",rest:0}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f2 set from storage computer:alu result
data modify storage computer:cpu pc set value 176
return 1
