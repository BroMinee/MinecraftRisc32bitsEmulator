# 4 instructions, from pc 752 to 764
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x10, 268(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 268
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# slli x10, x10, 1
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1073741824},"right":2},-2147483648]}]}
# addi x10, x10, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 7140
data modify storage computer:cpu x1 set value 768
data modify storage computer:cpu pc set value 7904
return 1
