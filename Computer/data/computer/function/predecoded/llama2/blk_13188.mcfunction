# 10 instructions, from pc 13188 to 13224
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# divu x13, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/divu
data modify storage computer:cpu x13 set from storage computer:alu result
# add x14, x11, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x12"}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x16, x15, 0
data modify storage computer:cpu x16 set from storage computer:cpu x15
# addi x12, x12, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:1}
data modify storage computer:cpu x12 set from storage computer:alu result
# mulhu x17, x15, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/mulhu
data modify storage computer:cpu x17 set from storage computer:alu result
# remu x10, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/remu
data modify storage computer:cpu x10 set from storage computer:alu result
# srli x15, x17, 3
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":8},"right":536870912}
# addi x13, x13, 48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:48}
data modify storage computer:cpu x13 set from storage computer:alu result
# sb x13, 0(x14)
data modify storage computer:cpu pc set value 13220
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:13224,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:13224,rest:1}
# bltu x28, x16, -36
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/bltu
data modify storage computer:cpu pc set value 13228
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 13188
return 1
