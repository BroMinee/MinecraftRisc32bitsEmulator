# mul x15, x27, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3480
return 1
