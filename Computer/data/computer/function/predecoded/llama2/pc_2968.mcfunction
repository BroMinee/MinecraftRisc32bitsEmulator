# bltu x15, x12, -1856
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2972
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1112
return 1
