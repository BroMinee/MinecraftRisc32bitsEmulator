# mul x16, x15, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mul
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 148
return 1
