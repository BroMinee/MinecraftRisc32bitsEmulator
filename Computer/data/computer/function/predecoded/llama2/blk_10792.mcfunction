# 4 instructions, from pc 10792 to 10804
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x11, 16384
data modify storage computer:cpu x11 set value 16384
# flw f14, -880(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},-880]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:-880}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:10796,next:10800,rd:"f14",rest:2}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# feq.s x15, f10, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/feq.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 184
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10808
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10988
return 1
