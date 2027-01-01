# 5 instructions, from pc 14812 to 14828
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lbu x14, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x11, x11, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x14, -1(x15)
data modify storage computer:cpu pc set value 14824
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-1}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:14828,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:14828,rest:1}
# bne x12, x11, -16
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 14832
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 14812
return 1
