# 5 instructions, from pc 3088 to 3104
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x9, x9, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:1}
data modify storage computer:cpu x9 set from storage computer:alu result
# add x18, x18, x26
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x18",b:"x26"}
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x19, x19, x24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x19",b:"x24"}
data modify storage computer:cpu x19 set from storage computer:alu result
# add x20, x20, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x21"}
data modify storage computer:cpu x20 set from storage computer:alu result
# bne x9, x27, -240
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3108
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2864
return 1
