# 6 instructions, from pc 2764 to 2784
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lw x15, 48(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 48
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x29, 188(x2)
data modify storage computer:cpu pc set value 2768
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 188
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# add x11, x10, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x14, x15, 2
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":536870912},"right":2},-2147483648]}]}
# add x29, x29, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x17, x26, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 2788
return 1
