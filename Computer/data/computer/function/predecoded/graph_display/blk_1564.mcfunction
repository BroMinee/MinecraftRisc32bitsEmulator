# 2 instructions, from pc 1564 to 1568
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flw f14, 1508(x25)
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value 1508
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmadd f14, f30, f14, f29
data modify storage computer:cpu pc set value 1568
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
data modify storage computer:cpu rs3_val set from storage computer:cpu f29
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1572
return 1
