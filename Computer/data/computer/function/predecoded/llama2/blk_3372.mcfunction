# 3 instructions, from pc 3372 to 3380
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f15, 0(x8)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x8
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x9, x0, 0
data modify storage computer:cpu x9 set value 0
# addi x8, x8, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:4}
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 3384
return 1
