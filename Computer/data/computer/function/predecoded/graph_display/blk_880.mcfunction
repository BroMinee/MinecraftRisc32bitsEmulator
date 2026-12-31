# 8 instructions, from pc 880 to 908
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# addi x11, x15, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x29, x29, -9
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value -9
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# slli x11, x11, 2
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},"right":2},-2147483648]}]}
# add x31, x12, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
# andi x29, x29, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x29 set from storage computer:alu result
# flw f15, 352(x31)
data modify storage computer:cpu pc set value 904
data modify storage computer:alu a set from storage computer:cpu x31
data modify storage computer:alu b set value 352
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bltu x22, x29, 2748
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/bltu
data modify storage computer:cpu pc set value 912
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 3656
return 1
