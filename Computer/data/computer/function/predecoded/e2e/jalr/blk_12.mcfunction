# 3 instructions, from pc 12 to 20
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x1, x1, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# jalr x5, 4(x2)
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 4
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set value 24
data modify storage computer:cpu pc set from storage computer:alu result
return 1
