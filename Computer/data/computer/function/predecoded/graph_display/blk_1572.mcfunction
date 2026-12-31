# 5 instructions, from pc 1572 to 1588
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# flw f29, 1428(x30)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1428]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:1428}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fmul.s f30, f31, f14
data modify storage computer:cpu pc set value 1576
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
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
