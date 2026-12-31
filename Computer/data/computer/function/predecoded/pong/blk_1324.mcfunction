# 10 instructions, from pc 1324 to 1360
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# lhu x11, -1084(x20)
data modify storage computer:alu a set from storage computer:cpu x20
data modify storage computer:alu b set value -1084
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x13, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x13, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x11, x11, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x11, x11, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":32768},"right":2},-2147483648]}]}
# srli x11, x11, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":65536},"right":65536}
# addi x15, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 180
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 180
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x10, x0, 61
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 61
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 1564
data modify storage computer:cpu x1 set value 1364
data modify storage computer:cpu pc set value 2924
return 1
