# 3 instructions, from pc 384 to 392
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x15, 0(x28)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x28
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x28, x28, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x28",imm:1}
data modify storage computer:cpu x28 set from storage computer:alu result
# bne x5, x28, -304
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 396
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 88
return 1
