# bgeu x15, x12, 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 15064
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 15072
return 1
