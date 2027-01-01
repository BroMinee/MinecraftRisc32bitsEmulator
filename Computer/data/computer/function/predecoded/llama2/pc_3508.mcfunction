# mul x23, x23, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/mul
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 3512
return 1
