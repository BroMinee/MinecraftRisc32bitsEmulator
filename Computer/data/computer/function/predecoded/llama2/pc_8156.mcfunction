# mul x23, x27, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 8160
return 1
