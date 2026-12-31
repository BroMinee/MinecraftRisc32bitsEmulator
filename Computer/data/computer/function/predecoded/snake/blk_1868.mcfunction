# 3 instructions, from pc 1868 to 1876
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x17, x27, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# andi x27, x17, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value 63
function computer:instruction/andi
data modify storage computer:cpu x27 set from storage computer:alu result
# jal x0, -1284
data modify storage computer:cpu pc set value 592
return 1
