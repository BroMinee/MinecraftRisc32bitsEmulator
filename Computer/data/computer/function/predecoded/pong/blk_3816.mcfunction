# 3 instructions, from pc 3816 to 3824
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x14, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x27, x14, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 32
function computer:instruction/andi
data modify storage computer:cpu x27 set from storage computer:alu result
# beq x27, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3828
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3856
return 1
