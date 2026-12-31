# 3 instructions, from pc 1988 to 1996
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# or x17, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
data modify storage computer:cpu x17 set compute default integer computer:alu/or_regs
# addi x16, x0, 63
data modify storage computer:cpu x16 set value 63
# bltu x16, x17, 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2000
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2048
return 1
