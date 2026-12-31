# 5 instructions, from pc 11252 to 11268
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# sub x31, x12, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x12",b:"x17"}
data modify storage computer:cpu x31 set from storage computer:alu result
# add x15, x11, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x17"}
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x30, x31, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x30 set from storage computer:alu result
# add x17, x10, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x17"}
data modify storage computer:cpu x17 set from storage computer:alu result
# add x29, x15, x30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x30"}
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 11272
return 1
