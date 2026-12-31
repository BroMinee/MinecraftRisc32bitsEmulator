# 2 instructions, from pc 0 to 4
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x2, x2, 256
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},256]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:256}
data modify storage computer:cpu x2 set from storage computer:alu result
# lh x1, 0(x0)
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu _mem_addr set from storage computer:cpu x0
function computer:instruction/fast/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 8
return 1
