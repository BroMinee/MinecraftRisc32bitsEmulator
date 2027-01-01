# 5 instructions, from pc 13364 to 13380
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x14, 12(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lw x1, 28(x2)
data modify storage computer:cpu pc set value 13368
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:28}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x10, x14, 0
data modify storage computer:cpu x10 set from storage computer:cpu x14
# addi x2, x2, 32
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},32]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:32}
data modify storage computer:cpu x2 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 13380
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
