# bgeu x21, x24, -504
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 8708
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8200
return 1
