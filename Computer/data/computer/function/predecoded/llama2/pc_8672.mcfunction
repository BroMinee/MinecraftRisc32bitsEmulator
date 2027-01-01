# bltu x19, x12, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bltu
data modify storage computer:cpu pc set value 8676
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8696
return 1
