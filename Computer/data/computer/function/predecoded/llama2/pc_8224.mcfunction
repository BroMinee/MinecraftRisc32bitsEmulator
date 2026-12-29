# bgeu x18, x19, 596
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 8228
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8820
return 1
