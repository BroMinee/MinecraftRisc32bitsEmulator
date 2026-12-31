# 2 instructions, from pc 20 to 24
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x2, x2, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1}
data modify storage computer:cpu x2 set from storage computer:alu result
# bgeu x1, x2, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 28
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 20
return 1
