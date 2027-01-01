# bltu x5, x12, -24
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bltu
data modify storage computer:cpu pc set value 12252
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 12224
return 1
