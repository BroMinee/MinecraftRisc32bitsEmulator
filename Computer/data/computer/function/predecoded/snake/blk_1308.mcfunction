# 10 instructions, from pc 1308 to 1344
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# lw x13, 0(x6)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x6
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# slli x11, x13, 20
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":2048},1048576]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":2048},"right":2},-2147483648]}]}
# srli x12, x11, 22
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":4194304},"right":1024}
# add x12, x21, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x12"}
data modify storage computer:cpu x12 set from storage computer:alu result
# lbu x17, 0(x12)
data modify storage computer:cpu pc set value 1324
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# srli x15, x11, 19
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":524288},"right":8192}
# andi x15, x15, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 6
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# sra x14, x17, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sra
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x14, x14, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 3
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, -36
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1348
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1308
return 1
