# 3 instructions, from pc 5088 to 5096
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x25, x5, -3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},-3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x5",imm:-3}
data modify storage computer:cpu x25 set from storage computer:alu result
# andi x25, x25, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x25 set from storage computer:alu result
# bgeu x31, x25, 504
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5100
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5600
return 1
