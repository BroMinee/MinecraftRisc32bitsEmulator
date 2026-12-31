# 9 instructions, from pc 852 to 884
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lw x15, 252(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},252]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:252}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# add x21, x21, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x19"}
data modify storage computer:cpu x21 set from storage computer:alu result
# sw x10, 0(x21)
data modify storage computer:cpu pc set value 860
data modify storage computer:cpu _mem_addr set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:864,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:864,rest:6}
# add x15, x15, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x19"}
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x10, 0(x15)
data modify storage computer:cpu pc set value 868
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x12, 112(x2)
data modify storage computer:cpu pc set value 872
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},112]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:112}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x11, x8, 0
data modify storage computer:cpu x11 set from storage computer:cpu x8
# addi x9, x9, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:1}
data modify storage computer:cpu x9 set from storage computer:alu result
# jal x1, 10716
data modify storage computer:cpu x1 set value 888
data modify storage computer:cpu pc set value 11600
return 1
