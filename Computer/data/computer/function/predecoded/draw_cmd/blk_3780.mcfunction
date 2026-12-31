# 5 instructions, from pc 3780 to 3796
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x11, 24(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:24}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# addi x6, x0, 15
data modify storage computer:cpu x6 set value 15
# addi x30, x15, 1772
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1772]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1772}
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x17, x0, 255
data modify storage computer:cpu x17 set value 255
data modify storage computer:cpu pc set value 3800
return 1
