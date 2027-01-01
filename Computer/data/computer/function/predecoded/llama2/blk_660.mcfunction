# 4 instructions, from pc 660 to 672
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x10, 16384
data modify storage computer:cpu x10 set value 16384
# addi x10, x10, -1020
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-1020]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-1020}
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x23, 204(x2)
data modify storage computer:cpu pc set value 668
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},204]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:204}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# jal x1, 10860
data modify storage computer:cpu x1 set value 676
data modify storage computer:cpu pc set value 11532
return 1
