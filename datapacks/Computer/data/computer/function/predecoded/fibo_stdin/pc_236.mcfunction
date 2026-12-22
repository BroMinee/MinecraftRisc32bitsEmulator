# bgeu x15, x10, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 240
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 276
return 1
