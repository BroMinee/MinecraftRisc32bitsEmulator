# 5 instructions, from pc 4104 to 4120
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# add x9, x9, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x9",b:"x16"}
data modify storage computer:cpu x9 set from storage computer:alu result
# or x15, x8, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
data modify storage computer:cpu x15 set compute default integer computer:alu/or_regs
# add x18, x18, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x18",b:"x21"}
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x20, x26, x9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x26",b:"x9"}
data modify storage computer:cpu x20 set from storage computer:alu result
# bltu x22, x15, -56
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4124
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4064
return 1
