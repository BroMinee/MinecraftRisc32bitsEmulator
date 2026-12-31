# 5 instructions, from pc 2624 to 2640
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x8, 8192
data modify storage computer:cpu x8 set value 8192
# lbu x10, -1091(x8)
data modify storage computer:cpu pc set value 2628
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-1091]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:-1091}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x2, 16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},16]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:16}
data modify storage computer:cpu x11 set from storage computer:alu result
# lui x9, 8192
data modify storage computer:cpu x9 set value 8192
# jal x1, 3148
data modify storage computer:cpu x1 set value 2644
data modify storage computer:cpu pc set value 5788
return 1
