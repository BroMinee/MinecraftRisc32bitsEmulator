# 9 instructions, from pc 11912 to 11944
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# divu x6, x30, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/divu
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x31, x14, 0
data modify storage computer:cpu x31 set from storage computer:cpu x14
# addi x13, x13, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:1}
data modify storage computer:cpu x13 set from storage computer:alu result
# mulhu x7, x14, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mulhu
data modify storage computer:cpu x7 set from storage computer:alu result
# remu x30, x30, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/remu
data modify storage computer:cpu x30 set from storage computer:alu result
# srli x14, x7, 3
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"},"right":8},"right":536870912}
# addi x6, x6, 48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x6",imm:48}
data modify storage computer:cpu x6 set from storage computer:alu result
# sb x6, -1(x13)
data modify storage computer:cpu pc set value 11940
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:-1}
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:11944,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:11944,rest:1}
# bltu x9, x31, -32
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/bltu
data modify storage computer:cpu pc set value 11948
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11912
return 1
