# flw f2, 0(x0)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x0
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:0,next:4,rd:"f2",rest:0}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f2 set from storage computer:alu result
data modify storage computer:cpu pc set value 4
return 1
