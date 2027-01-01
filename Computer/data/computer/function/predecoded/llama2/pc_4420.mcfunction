# bgeu x15, x17, 136
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 4424
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4556
return 1
