# sub x28, x28, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 1516
return 1
