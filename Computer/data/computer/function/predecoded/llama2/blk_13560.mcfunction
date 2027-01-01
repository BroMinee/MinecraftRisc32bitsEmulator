# 3 instructions, from pc 13560 to 13568
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x11, x26, 0
data modify storage computer:cpu x11 set from storage computer:cpu x26
# addi x10, x25, 0
data modify storage computer:cpu x10 set from storage computer:cpu x25
# jalr x1, 0(x9)
data modify storage computer:cpu pc set value 13568
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set value 13572
data modify storage computer:cpu pc set from storage computer:alu result
return 1
