# 5 instructions, from pc 6920 to 6936
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# flw f13, 28(x12)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x12",imm:28}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6920,next:6924,rd:"f13",rest:4}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f14, 0(x20)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x20
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:6924,next:6928,rd:"f14",rest:3}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# lw x27, 12(x2)
data modify storage computer:cpu pc set value 6928
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# fmadd f15, f13, f14, f15
data modify storage computer:cpu pc set value 6932
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f13",b:"f14",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bge x27, x13, 144
execute store result score _rs1 alu run data get storage computer:cpu x27
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6940
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 7080
return 1
