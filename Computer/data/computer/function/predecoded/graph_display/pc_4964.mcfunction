# bltu x14, x5, 704
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4968
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5668
return 1
