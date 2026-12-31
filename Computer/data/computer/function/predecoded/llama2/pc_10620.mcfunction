# bgeu x15, x27, 124
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10624
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 10744
return 1
