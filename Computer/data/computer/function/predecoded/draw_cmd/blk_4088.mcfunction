# 3 instructions, from pc 4088 to 4096
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# add x8, x8, x27
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x8",b:"x27"}
data modify storage computer:cpu x8 set from storage computer:alu result
# sub x18, x18, x24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x18",b:"x24"}
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x19, x25, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x25",b:"x8"}
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 4100
return 1
