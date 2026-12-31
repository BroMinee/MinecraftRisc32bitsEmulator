# 7 instructions, from pc 5048 to 5072
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x30, 12288
data modify storage computer:cpu x30 set value 12288
# addi x30, x30, -1108
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},-1108]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:-1108}
data modify storage computer:cpu x30 set from storage computer:alu result
# add x30, x30, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x30",b:"x10"}
data modify storage computer:cpu x30 set from storage computer:alu result
# lbu x5, -1(x30)
data modify storage computer:cpu pc set value 5060
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},-1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:-1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x30, x0, 254
data modify storage computer:cpu x30 set value 254
# addi x23, x10, 0
data modify storage computer:cpu x23 set from storage computer:cpu x10
# beq x5, x30, 480
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 5076
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5552
return 1
