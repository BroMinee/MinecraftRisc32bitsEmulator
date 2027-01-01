# 3 instructions, from pc 4688 to 4696
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x9, 1(x27)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x27",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x27, x27, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:1}
data modify storage computer:cpu x27 set from storage computer:alu result
# bne x9, x0, -480
execute store result score _rs1 alu run data get storage computer:cpu x9
data modify storage computer:cpu pc set value 4700
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4216
return 1
