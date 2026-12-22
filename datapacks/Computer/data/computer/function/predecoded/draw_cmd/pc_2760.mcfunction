# mul x26, x7, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 2764
return 1
