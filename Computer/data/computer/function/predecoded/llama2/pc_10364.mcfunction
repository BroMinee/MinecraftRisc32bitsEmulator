# bltu x28, x16, -36
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/bltu
data modify storage computer:cpu pc set value 10368
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10328
return 1
