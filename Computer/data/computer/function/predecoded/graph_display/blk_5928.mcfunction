# 6 instructions, from pc 5928 to 5948
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# add x11, x12, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x13"}
data modify storage computer:cpu x11 set from storage computer:alu result
# lbu x11, 319(x11)
data modify storage computer:cpu pc set value 5932
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},319]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:319}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x17, x0, 7
data modify storage computer:cpu x17 set value 7
# addi x11, x11, -8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},-8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:-8}
data modify storage computer:cpu x11 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# bgeu x17, x11, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 5952
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5992
return 1
