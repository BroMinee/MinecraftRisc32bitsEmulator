# 4 instructions, from pc 2544 to 2556
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# lbu x14, -1091(x15)
data modify storage computer:cpu pc set value 2548
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1091]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-1091}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 2
data modify storage computer:cpu x15 set value 2
# bltu x15, x14, 260
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2560
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2816
return 1
