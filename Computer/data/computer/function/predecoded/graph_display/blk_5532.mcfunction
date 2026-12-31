# 2 instructions, from pc 5532 to 5536
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# andi x21, x21, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x21 set from storage computer:alu result
# bltu x31, x21, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/bltu
data modify storage computer:cpu pc set value 5540
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5552
return 1
