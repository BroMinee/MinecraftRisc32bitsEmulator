# bltu x15, x23, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/bltu
data modify storage computer:cpu pc set value 7644
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7680
return 1
