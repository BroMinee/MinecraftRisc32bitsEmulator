# 2 instructions, from pc 352 to 356
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lhu x15, -1046(x18)
data modify storage computer:alu a set from storage computer:cpu x18
data modify storage computer:alu b set value -1046
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# bgeu x15, x25, 104
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 360
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 460
return 1
