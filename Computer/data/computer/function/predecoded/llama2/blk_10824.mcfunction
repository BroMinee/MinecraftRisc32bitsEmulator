# 3 instructions, from pc 10824 to 10832
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x15, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-1}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 31
data modify storage computer:cpu x13 set value 31
# bgeu x13, x14, 588
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10836
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11420
return 1
