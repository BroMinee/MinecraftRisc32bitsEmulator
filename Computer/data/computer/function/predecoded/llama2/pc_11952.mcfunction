# bgeu x12, x13, 1024
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 11956
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 12976
return 1
