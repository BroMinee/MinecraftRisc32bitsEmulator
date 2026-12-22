# mul x13, x13, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 3736
return 1
