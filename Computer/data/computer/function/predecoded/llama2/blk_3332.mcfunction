# 5 instructions, from pc 3332 to 3348
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lbu x14, 3(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},3]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:3}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 9
data modify storage computer:cpu x13 set value 9
# addi x15, x14, -48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:-48}
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# bgeu x13, x15, 36
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 3352
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 3384
return 1
