# bltu x12, x15, 48
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 10180
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10224
return 1
