# 12 instructions, from pc 1676 to 1720
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# lbu x15, -1091(x14)
data modify storage computer:cpu pc set value 1680
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-1091]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:-1091}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# lbu x13, -1092(x13)
data modify storage computer:cpu pc set value 1688
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-1092]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:-1092}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# andi x15, x15, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x15, -1091(x14)
data modify storage computer:cpu pc set value 1700
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-1091]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:-1091}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1704,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1704,rest:5}
# lui x12, 268304384
data modify storage computer:cpu x12 set value 268304384
# sw x15, 0(x12)
data modify storage computer:cpu pc set value 1708
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1712,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1712,rest:3}
# sw x13, 28(x12)
data modify storage computer:cpu pc set value 1712
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x12",imm:28}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1716,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1716,rest:2}
# addi x14, x0, 2
data modify storage computer:cpu x14 set value 2
# bltu x14, x15, 1072
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 1724
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2792
return 1
