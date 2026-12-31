# 18 instructions, from pc 252 to 320
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f12, 1436(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1436]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1436}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:256,next:260,rd:"f12",rest:16}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f12 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# addi x15, x15, 1252
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1252]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1252}
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x12, 12288
data modify storage computer:cpu x12 set value 12288
# sw x15, 12(x2)
data modify storage computer:cpu pc set value 272
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:276,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:276,rest:12}
# addi x22, x0, 1
data modify storage computer:cpu x22 set value 1
# addi x12, x12, -1428
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},-1428]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:-1428}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x15, x10, 0
data modify storage computer:cpu x15 set from storage computer:cpu x10
# addi x30, x0, 0
data modify storage computer:cpu x30 set value 0
# addi x16, x0, 0
data modify storage computer:cpu x16 set value 0
# addi x11, x0, 0
data modify storage computer:cpu x11 set value 0
# addi x29, x0, 32
data modify storage computer:cpu x29 set value 32
# addi x28, x0, 120
data modify storage computer:cpu x28 set value 120
# addi x6, x0, 112
data modify storage computer:cpu x6 set value 112
# addi x7, x0, 105
data modify storage computer:cpu x7 set value 105
# addi x31, x0, 0
data modify storage computer:cpu x31 set value 0
# addi x13, x0, 1
data modify storage computer:cpu x13 set value 1
data modify storage computer:cpu pc set value 324
return 1
