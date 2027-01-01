# bgeu x11, x27, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 14024
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 14048
return 1
