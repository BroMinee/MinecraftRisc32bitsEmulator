# 7 instructions, from pc 784 to 808
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x10, 12(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# add x10, x10, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x14"}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x14, x14, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:1}
data modify storage computer:cpu x14 set from storage computer:alu result
# add x17, x15, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x14"}
data modify storage computer:cpu x17 set from storage computer:alu result
# lbu x10, 0(x10)
data modify storage computer:cpu pc set value 800
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lbu x17, -1(x17)
data modify storage computer:cpu pc set value 804
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},-1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x17",imm:-1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# bne x17, x10, 3936
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 812
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4744
return 1
