# 23 instructions, from pc 644 to 732
execute unless score _n_cycles Time matches 23.. run return fail
scoreboard players remove _n_cycles Time 23
scoreboard players add cycle stats 23
scoreboard players add pc_predecoded_hit alu 23
# fcvt.s.w f13, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f14, 1444(x23)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},1444]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x23",imm:1444}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:648,next:652,rd:"f14",rest:21}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f15, 1404(x8)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},1404]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:1404}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:652,next:656,rd:"f15",rest:20}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f13, f0
data modify storage computer:cpu pc set value 656
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f13",b:"f0",c:"f0",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmv.w.x f10, x0
data modify storage computer:cpu pc set value 660
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# lui x28, 8192
data modify storage computer:cpu x28 set value 8192
# lui x10, 8192
data modify storage computer:cpu x10 set value 8192
# lui x6, 8192
data modify storage computer:cpu x6 set value 8192
# fdiv.s f13, f13, f14
data modify storage computer:cpu pc set value 676
data modify storage computer:alu result set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f13",b:"f14",c:"f14",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# addi x21, x5, 0
data modify storage computer:cpu x21 set from storage computer:cpu x5
# addi x28, x28, 1384
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},1384]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x28",imm:1384}
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x10, x10, 1292
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},1292]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:1292}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x6, x6, 1360
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},1360]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x6",imm:1360}
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x13, x12, 0
data modify storage computer:cpu x13 set from storage computer:cpu x12
# addi x14, x19, 0
data modify storage computer:cpu x14 set from storage computer:cpu x19
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x16, x0, 16
data modify storage computer:cpu x16 set value 16
# addi x9, x0, 4
data modify storage computer:cpu x9 set value 4
# addi x22, x0, 5
data modify storage computer:cpu x22 set value 5
# addi x7, x31, 0
data modify storage computer:cpu x7 set from storage computer:cpu x31
# addi x20, x29, 0
data modify storage computer:cpu x20 set from storage computer:cpu x29
# addi x5, x11, 0
data modify storage computer:cpu x5 set from storage computer:cpu x11
# fsub.s f13, f13, f15
data modify storage computer:cpu pc set value 732
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f13",b:"f15",c:"f15",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 736
return 1
