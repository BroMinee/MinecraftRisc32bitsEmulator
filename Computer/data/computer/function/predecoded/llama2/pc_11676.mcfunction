# bgeu x14, x12, 92
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 11680
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11768
return 1
