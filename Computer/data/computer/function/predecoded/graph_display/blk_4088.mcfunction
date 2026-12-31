# 2 instructions, from pc 4088 to 4092
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flw f29, 1428(x30)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1428]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:1428}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:4088,next:4092,rd:"f29",rest:1}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x29, x0, 0
data modify storage computer:cpu x29 set value 0
data modify storage computer:cpu pc set value 4096
return 1
