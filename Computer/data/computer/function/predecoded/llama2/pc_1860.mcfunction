# mul x17, x17, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mul
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 1864
return 1
