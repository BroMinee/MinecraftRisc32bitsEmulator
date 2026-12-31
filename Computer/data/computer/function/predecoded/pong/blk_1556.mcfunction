# 2 instructions, from pc 1556 to 1560
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x14, -1090(x25)
data modify storage computer:cpu pc set value 1560
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1090
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1564
return 1
