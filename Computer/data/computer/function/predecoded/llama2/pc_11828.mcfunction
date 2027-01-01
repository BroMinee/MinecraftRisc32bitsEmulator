# bgeu x13, x30, 1116
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 11832
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 12944
return 1
