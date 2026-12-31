# bltu x6, x14, 172
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 9452
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9620
return 1
