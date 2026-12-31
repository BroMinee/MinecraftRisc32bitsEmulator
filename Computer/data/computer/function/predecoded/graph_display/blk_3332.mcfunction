# 5 instructions, from pc 3332 to 3348
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x18, x18, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x18",imm:1}
data modify storage computer:cpu x18 set from storage computer:alu result
# sb x14, 0(x15)
data modify storage computer:cpu pc set value 3336
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3340,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3340,rest:3}
# lbu x14, 0(x18)
data modify storage computer:cpu pc set value 3340
data modify storage computer:cpu _mem_addr set from storage computer:cpu x18
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x14, x0, -16
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3352
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3332
return 1
