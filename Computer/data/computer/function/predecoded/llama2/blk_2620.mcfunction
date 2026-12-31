# 21 instructions, from pc 2620 to 2700
execute unless score _n_cycles Time matches 21.. run return fail
scoreboard players remove _n_cycles Time 21
scoreboard players add cycle stats 21
scoreboard players add pc_predecoded_hit alu 21
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f4, 168(x15)
data modify storage computer:cpu pc set value 2624
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},168]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:168}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f3, 172(x15)
data modify storage computer:cpu pc set value 2632
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},172]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:172}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f2, 176(x15)
data modify storage computer:cpu pc set value 2640
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},176]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:176}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f1, 180(x15)
data modify storage computer:cpu pc set value 2648
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},180]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:180}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f0, 184(x15)
data modify storage computer:cpu pc set value 2656
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},184]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:184}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f10, 188(x15)
data modify storage computer:cpu pc set value 2664
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},188]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:188}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f11, 192(x15)
data modify storage computer:cpu pc set value 2672
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},192]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:192}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# lui x17, 12288
data modify storage computer:cpu x17 set value 12288
# lw x15, 84(x2)
data modify storage computer:cpu pc set value 2680
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},84]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:84}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# flw f12, 144(x17)
data modify storage computer:cpu pc set value 2684
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x17",imm:144}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# addi x12, x22, 0
data modify storage computer:cpu x12 set from storage computer:cpu x22
# addi x14, x8, 0
data modify storage computer:cpu x14 set from storage computer:cpu x8
# add x10, x15, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x8"}
data modify storage computer:cpu x10 set from storage computer:alu result
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
data modify storage computer:cpu pc set value 2704
return 1
