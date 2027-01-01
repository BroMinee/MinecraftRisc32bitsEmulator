# 6 instructions, from pc 4908 to 4928
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lw x13, 0(x26)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x12, 0(x24)
data modify storage computer:cpu pc set value 4912
data modify storage computer:cpu _mem_addr set from storage computer:cpu x24
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x11, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1}
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x14, -152(x8)
data modify storage computer:cpu pc set value 4920
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-152]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:-152}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4924,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4924,rest:2}
# addi x20, x20, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:1}
data modify storage computer:cpu x20 set from storage computer:alu result
# jal x1, 2436
data modify storage computer:cpu x1 set value 4932
data modify storage computer:cpu pc set value 7364
return 1
