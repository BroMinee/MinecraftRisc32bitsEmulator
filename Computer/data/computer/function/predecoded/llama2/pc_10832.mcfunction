# bgeu x13, x14, 588
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 10836
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11420
return 1
