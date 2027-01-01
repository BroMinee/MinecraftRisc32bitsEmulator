# 3 instructions, from pc 1796 to 1804
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f15, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1796,next:1800,rd:"f15",rest:2}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f14, 0(x12)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1800,next:1804,rd:"f14",rest:1}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# bge x13, x24, -64
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 1808
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1740
return 1
