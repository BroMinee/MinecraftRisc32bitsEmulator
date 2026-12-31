# bgeu x14, x27, 92
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 11100
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11188
return 1
