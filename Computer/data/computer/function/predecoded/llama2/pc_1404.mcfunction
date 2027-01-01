# mul x14, x27, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1408
return 1
