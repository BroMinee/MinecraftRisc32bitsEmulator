# bltu x1, x2, -16
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/bltu
data modify storage computer:cpu pc set value 20
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 0
return 1
