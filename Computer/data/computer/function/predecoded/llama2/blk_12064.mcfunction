# 10 instructions, from pc 12064 to 12100
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# lw x14, 0(x2)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x30, 268304384
data modify storage computer:cpu x30 set value 268304384
# addi x30, x30, 1284
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1284]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:1284}
data modify storage computer:cpu x30 set from storage computer:alu result
# lw x31, 0(x14)
data modify storage computer:cpu pc set value 12076
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x14, x14, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:4}
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x14, 0(x2)
data modify storage computer:cpu pc set value 12084
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:12088,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:12088,rest:4}
# lbu x6, 0(x31)
data modify storage computer:cpu pc set value 12088
data modify storage computer:cpu _mem_addr set from storage computer:cpu x31
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x14, x15, 0
data modify storage computer:cpu x14 set from storage computer:cpu x15
# addi x5, x0, 251
data modify storage computer:cpu x5 set value 251
# beq x6, x0, -388
execute store result score _rs1 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 12104
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11712
return 1
