# mul x9, x8, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 8956
return 1
