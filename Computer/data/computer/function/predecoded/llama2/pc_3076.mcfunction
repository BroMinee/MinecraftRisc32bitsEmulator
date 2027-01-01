# bltu x13, x15, -1648
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 3080
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1428
return 1
