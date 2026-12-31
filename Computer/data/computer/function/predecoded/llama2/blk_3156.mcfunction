# 4 instructions, from pc 3156 to 3168
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fmv.w.x f15, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# lw x15, 40(x2)
data modify storage computer:cpu pc set value 3160
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 40
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x28, x16, 2
data modify storage computer:cpu x28 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},"right":536870912},"right":2},-2147483648]}]}
# add x28, x6, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 3172
return 1
