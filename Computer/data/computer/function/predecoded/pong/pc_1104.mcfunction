# mul x14, x14, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1108
return 1
