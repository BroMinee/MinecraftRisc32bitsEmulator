# 6 instructions, from pc 1100 to 1120
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# fsub.s f15, f12, f14
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f12",b:"f14",c:"f14",rd:"f15"}
execute if score error stats matches 1.. run return 1
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f13, 1516(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1516]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1516}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1108,next:1112,rd:"f13",rest:3}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f13 set from storage computer:alu result
# addi x9, x11, 0
data modify storage computer:cpu x9 set from storage computer:cpu x11
# flt.s x15, f15, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 28
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1124
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1148
return 1
