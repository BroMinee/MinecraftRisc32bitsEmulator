# mul x22, x15, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/mul
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 1532
return 1
