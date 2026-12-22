# bgeu x17, x11, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 5952
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5992
return 1
