# 12 instructions, from pc 2536 to 2580
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# lw x20, 44(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},44]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:44}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x9, 196(x2)
data modify storage computer:cpu pc set value 2540
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},196]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:196}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# lw x21, 36(x2)
data modify storage computer:cpu pc set value 2544
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},36]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:36}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x26, 20(x2)
data modify storage computer:cpu pc set value 2548
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:20}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
# lw x8, 204(x2)
data modify storage computer:cpu pc set value 2552
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},204]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:204}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# lw x12, 172(x2)
data modify storage computer:cpu pc set value 2556
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},172]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:172}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# addi x10, x8, 0
data modify storage computer:cpu x10 set from storage computer:cpu x8
# add x12, x12, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x21"}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x20, 0
data modify storage computer:cpu x14 set from storage computer:cpu x20
# addi x13, x26, 0
data modify storage computer:cpu x13 set from storage computer:cpu x26
# jal x1, 2288
data modify storage computer:cpu x1 set value 2584
data modify storage computer:cpu pc set value 4868
return 1
