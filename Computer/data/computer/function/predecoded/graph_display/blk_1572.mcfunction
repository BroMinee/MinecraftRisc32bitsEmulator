# 5 instructions, from pc 1572 to 1588
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# flw f29, 1428(x30)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1428]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:1428}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:1572,next:1576,rd:"f29",rest:4}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fmul.s f30, f31, f14
data modify storage computer:cpu pc set value 1576
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f31",b:"f14",c:"f14",rd:"f30"}
execute if score error stats matches 1.. run return 1
# addi x11, x0, 1
data modify storage computer:cpu x11 set value 1
# fsgnj.s f14, f29, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fsgnj.s
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x29, x0, 21
data modify storage computer:cpu x29 set value 21
data modify storage computer:cpu pc set value 1592
return 1
