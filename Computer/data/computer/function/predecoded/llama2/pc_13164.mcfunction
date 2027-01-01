# bltu x17, x13, -24
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bltu
data modify storage computer:cpu pc set value 13168
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 13140
return 1
