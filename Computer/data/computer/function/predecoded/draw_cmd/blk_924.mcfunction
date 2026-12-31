# 4 instructions, from pc 924 to 936
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x15, 602112
data modify storage computer:cpu x15 set value 602112
# lui x11, 1208320
data modify storage computer:cpu x11 set value 1208320
# addi x15, x15, 1151
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1151
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x11, x11, -1794
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value -1794
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 940
return 1
