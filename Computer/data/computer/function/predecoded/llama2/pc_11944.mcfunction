# bltu x9, x31, -32
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/bltu
data modify storage computer:cpu pc set value 11948
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11912
return 1
