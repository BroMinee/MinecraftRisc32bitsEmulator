# 3 instructions, from pc 340 to 348
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x26, x26, 512
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 512
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# addi x27, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# lui x25, 4096
data modify storage computer:cpu x25 set value 4096
data modify storage computer:cpu pc set value 352
return 1
