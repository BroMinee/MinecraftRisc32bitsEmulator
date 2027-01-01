# 17 instructions, from pc 4116 to 4180
execute unless score _n_cycles Time matches 17.. run return fail
scoreboard players remove _n_cycles Time 17
scoreboard players add cycle stats 17
scoreboard players add pc_predecoded_hit alu 17
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# addi x15, x15, 512
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},512]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:512}
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x15, 0(x15)
data modify storage computer:cpu pc set value 4124
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lbu x23, 0(x27)
data modify storage computer:cpu pc set value 4128
data modify storage computer:cpu _mem_addr set from storage computer:cpu x27
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# andi x25, x15, 127
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 127
function computer:instruction/andi
data modify storage computer:cpu x25 set from storage computer:alu result
# srli x14, x15, 14
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":16384},"right":262144}
# srli x15, x15, 7
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":128},"right":33554432}
# addi x25, x25, 128
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},128]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x25",imm:128}
data modify storage computer:cpu x25 set from storage computer:alu result
# andi x14, x14, 127
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 127
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x15, x15, 127
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 127
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x25, x25, 16
data modify storage computer:cpu x25 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":32768},"right":2},-2147483648]}]}
# addi x14, x14, 128
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},128]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:128}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x15, 128
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},128]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:128}
data modify storage computer:cpu x15 set from storage computer:alu result
# or x25, x25, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x25 set compute default integer computer:alu/or_regs
# slli x15, x15, 8
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":8388608},256]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":8388608},"right":2},-2147483648]}]}
# or x25, x25, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
data modify storage computer:cpu x25 set compute default integer computer:alu/or_regs
# beq x23, x0, -840
execute store result score _rs1 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 4184
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3340
return 1
