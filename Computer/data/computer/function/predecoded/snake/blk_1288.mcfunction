# 3 instructions, from pc 1288 to 1296
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lhu x14, -1046(x18)
data modify storage computer:alu a set from storage computer:cpu x18
data modify storage computer:alu b set value -1046
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# bgeu x14, x15, -368
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 1300
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 928
return 1
