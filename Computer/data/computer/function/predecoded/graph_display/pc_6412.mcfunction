# bltu x16, x17, 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/bltu
data modify storage computer:cpu pc set value 6416
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 6464
return 1
