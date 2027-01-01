# bltu x6, x14, 332
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 12564
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 12892
return 1
