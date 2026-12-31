# mul x10, x10, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 384
return 1
