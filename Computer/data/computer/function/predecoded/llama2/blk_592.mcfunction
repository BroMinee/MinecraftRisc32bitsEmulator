# 6 instructions, from pc 592 to 612
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lw x10, 256(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 256
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# slli x19, x9, 2
data modify storage computer:cpu x19 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":536870912},"right":2},-2147483648]}]}
# addi x11, x8, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# add x10, x10, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 8488
data modify storage computer:cpu x1 set value 616
data modify storage computer:cpu pc set value 9100
return 1
