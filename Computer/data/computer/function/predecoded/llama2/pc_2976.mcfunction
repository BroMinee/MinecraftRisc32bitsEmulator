# bltu x11, x14, -1864
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2980
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1112
return 1
