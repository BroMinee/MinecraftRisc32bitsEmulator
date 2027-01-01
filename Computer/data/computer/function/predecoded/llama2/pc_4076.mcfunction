# bltu x15, x14, 1232
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4080
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5308
return 1
