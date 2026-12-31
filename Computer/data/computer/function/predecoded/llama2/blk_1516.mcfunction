# 9 instructions, from pc 1516 to 1548
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lw x14, 20(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:20}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# fcvt.s.w f9, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f9 set from storage computer:alu result
# addi x21, x0, 0
data modify storage computer:cpu x21 set value 0
# fcvt.s.w f26, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f26 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# flw f25, 1736(x14)
data modify storage computer:cpu pc set value 1536
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1736]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:1736}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f25 set from storage computer:alu result
# addi x9, x0, 0
data modify storage computer:cpu x9 set value 0
# addi x20, x15, 0
data modify storage computer:cpu x20 set from storage computer:cpu x15
# addi x26, x13, 0
data modify storage computer:cpu x26 set from storage computer:cpu x13
data modify storage computer:cpu pc set value 1552
return 1
