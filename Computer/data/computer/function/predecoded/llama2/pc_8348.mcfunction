# sub x30, x27, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sub
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 8352
return 1
