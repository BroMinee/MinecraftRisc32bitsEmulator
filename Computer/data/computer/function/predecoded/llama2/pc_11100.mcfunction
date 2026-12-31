# bltu x18, x19, -104
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bltu
data modify storage computer:cpu pc set value 11104
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10996
return 1
