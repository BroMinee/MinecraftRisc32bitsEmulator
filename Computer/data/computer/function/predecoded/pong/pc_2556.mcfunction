# bltu x15, x14, 260
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2560
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2816
return 1
