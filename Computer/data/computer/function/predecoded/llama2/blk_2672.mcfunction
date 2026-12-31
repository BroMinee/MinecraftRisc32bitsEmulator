# 6 instructions, from pc 2672 to 2692
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# slli x9, x21, 2
data modify storage computer:cpu x9 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},"right":536870912},"right":2},-2147483648]}]}
# add x10, x10, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
# flw f9, 0(x10)
data modify storage computer:cpu pc set value 2680
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# addi x21, x21, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# fsgnjn.s f10, f9, f9
data modify storage computer:cpu pc set value 2688
data modify storage computer:cpu rs1_val set from storage computer:cpu f9
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fsgnjn.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 1724
data modify storage computer:cpu x1 set value 2696
data modify storage computer:cpu pc set value 4416
return 1
