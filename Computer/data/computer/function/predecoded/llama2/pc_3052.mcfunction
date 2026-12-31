# bltu x12, x14, -1644
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 3056
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1408
return 1
