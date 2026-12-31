# mul x6, x27, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/mul
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 972
return 1
