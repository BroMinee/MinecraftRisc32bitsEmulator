# 7 instructions, from pc 2132 to 2156
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x8, x8, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:1}
data modify storage computer:cpu x8 set from storage computer:alu result
# add x21, x21, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x28"}
data modify storage computer:cpu x21 set from storage computer:alu result
# add x19, x19, x27
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x27"}
data modify storage computer:cpu x19 set from storage computer:alu result
# sub x9, x9, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x9",b:"x25"}
data modify storage computer:cpu x9 set from storage computer:alu result
# add x20, x20, x24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x24"}
data modify storage computer:cpu x20 set from storage computer:alu result
# sub x18, x18, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x18",b:"x23"}
data modify storage computer:cpu x18 set from storage computer:alu result
# bne x8, x17, -312
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 2160
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1844
return 1
