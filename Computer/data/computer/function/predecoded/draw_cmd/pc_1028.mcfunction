# mul x15, x29, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1032
return 1
