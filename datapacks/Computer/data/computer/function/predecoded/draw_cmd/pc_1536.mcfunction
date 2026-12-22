# mul x13, x24, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1540
return 1
