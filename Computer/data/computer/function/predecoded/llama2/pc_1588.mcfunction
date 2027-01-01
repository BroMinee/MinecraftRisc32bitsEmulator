# mul x20, x20, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 1592
return 1
