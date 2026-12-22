# mul x28, x6, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 772
return 1
