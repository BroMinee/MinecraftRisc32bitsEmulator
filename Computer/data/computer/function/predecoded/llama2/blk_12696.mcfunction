# 3 instructions, from pc 12696 to 12704
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x6, x0, 9
data modify storage computer:cpu x6 set value 9
# addi x12, x14, 48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:48}
data modify storage computer:cpu x12 set from storage computer:alu result
# bltu x6, x14, 212
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 12708
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 12916
return 1
