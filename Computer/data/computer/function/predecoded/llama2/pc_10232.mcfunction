# bltu x15, x24, 532
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/bltu
data modify storage computer:cpu pc set value 10236
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10764
return 1
