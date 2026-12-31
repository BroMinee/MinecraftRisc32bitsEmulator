# sub x18, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sub
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 1804
return 1
