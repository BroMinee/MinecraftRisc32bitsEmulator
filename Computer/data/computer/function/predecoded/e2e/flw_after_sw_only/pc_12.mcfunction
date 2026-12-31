# flw f0, 0(x2)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:12,next:16,rd:"f0",rest:0}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f0 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
