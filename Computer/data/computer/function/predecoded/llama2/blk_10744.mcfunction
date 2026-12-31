# 5 instructions, from pc 10744 to 10760
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# sub x25, x25, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x25",b:"x23"}
data modify storage computer:cpu x25 set from storage computer:alu result
# sub x26, x26, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x26",b:"x23"}
data modify storage computer:cpu x26 set from storage computer:alu result
# sub x22, x22, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x22",b:"x23"}
data modify storage computer:cpu x22 set from storage computer:alu result
# sub x20, x20, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x20",b:"x23"}
data modify storage computer:cpu x20 set from storage computer:alu result
# bgeu x21, x24, -504
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10764
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10256
return 1
