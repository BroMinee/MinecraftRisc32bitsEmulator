# 2 instructions, from pc 584 to 588
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x28, x20, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# andi x20, x28, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 63
function computer:instruction/andi
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 592
return 1
