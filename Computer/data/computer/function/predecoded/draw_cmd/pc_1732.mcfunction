# mul x7, x8, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/mul
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 1736
return 1
