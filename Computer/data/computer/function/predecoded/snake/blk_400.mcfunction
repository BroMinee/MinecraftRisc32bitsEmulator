# 14 instructions, from pc 400 to 452
execute unless score _n_cycles Time matches 14.. run return fail
scoreboard players remove _n_cycles Time 14
scoreboard players add cycle stats 14
scoreboard players add pc_predecoded_hit alu 14
# sll x13, x24, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sll
data modify storage computer:cpu x13 set from storage computer:alu result
# xori x13, x13, -1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:sub","left":-1,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}}
# and x12, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
data modify storage computer:cpu x12 set compute default integer computer:alu/and_regs
# sll x15, x23, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sll
data modify storage computer:cpu x15 set from storage computer:alu result
# or x12, x12, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
data modify storage computer:cpu x12 set compute default integer computer:alu/or_regs
# addi x13, x0, 255
data modify storage computer:cpu x13 set value 255
# sb x12, 0(x14)
data modify storage computer:cpu pc set value 424
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:428,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:428,rest:7}
# srli x11, x11, 26
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":67108864},"right":64}
# andi x10, x10, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 63
function computer:instruction/andi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x12, x13, 0
data modify storage computer:cpu x12 set from storage computer:cpu x13
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 0
data modify storage computer:cpu x14 set value 0
# addi x27, x27, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:1}
data modify storage computer:cpu x27 set from storage computer:alu result
# jal x1, 1536
data modify storage computer:cpu x1 set value 456
data modify storage computer:cpu pc set value 1988
return 1
