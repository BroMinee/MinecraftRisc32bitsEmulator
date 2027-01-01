# 7 instructions, from pc 14636 to 14660
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# add x15, x28, x30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x28",b:"x30"}
data modify storage computer:cpu x15 set from storage computer:alu result
# add x14, x11, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x15"}
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x16, 0(x14)
data modify storage computer:cpu pc set value 14644
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# add x13, x10, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x15"}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x16, 0(x13)
data modify storage computer:cpu pc set value 14656
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:14660,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:14660,rest:1}
# bgeu x14, x12, 172
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 14664
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 14832
return 1
