# 10 instructions, from pc 1256 to 1292
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# flw f15, 0(x9)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x9
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1256,next:1260,rd:"f15",rest:9}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x15, x21, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x21",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# sltu x15, x0, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sltu
data modify storage computer:cpu x15 set from storage computer:alu result
# fsub.s f15, f15, f8
data modify storage computer:cpu pc set value 1268
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f8"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f15",b:"f8",c:"f8",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# sltu x14, x0, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/sltu
data modify storage computer:cpu x14 set from storage computer:alu result
# and x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x15 set compute default integer computer:alu/and_regs
# fdiv.s f15, f15, f9
data modify storage computer:cpu pc set value 1280
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f9"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f15",b:"f9",c:"f9",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f15, f15, f18
data modify storage computer:cpu pc set value 1284
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f18"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f18",c:"f18",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fcvt.w.s x19, f15
data modify storage computer:cpu pc set value 1288
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# bge x22, x19, -100
execute store result score _rs1 alu run data get storage computer:cpu x22
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 1296
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1192
return 1
