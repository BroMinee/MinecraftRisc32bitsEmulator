# mul x14, x21, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1364
return 1
