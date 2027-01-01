# 11 instructions, from pc 7872 to 7912
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# add x15, x20, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x8"}
data modify storage computer:cpu x15 set from storage computer:alu result
# add x14, x19, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x8"}
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x14, 0(x14)
data modify storage computer:cpu pc set value 7880
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x17, 0(x15)
data modify storage computer:cpu pc set value 7884
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# add x15, x26, x9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x26",b:"x9"}
data modify storage computer:cpu x15 set from storage computer:alu result
# add x15, x15, x18
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x18"}
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x13, 0(x15)
data modify storage computer:cpu pc set value 7896
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x14, 0
data modify storage computer:cpu x12 set from storage computer:cpu x14
# addi x11, x8, 0
data modify storage computer:cpu x11 set from storage computer:cpu x8
# addi x10, x21, 0
data modify storage computer:cpu x10 set from storage computer:cpu x21
# bne x17, x14, 16
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 7916
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 7928
return 1
