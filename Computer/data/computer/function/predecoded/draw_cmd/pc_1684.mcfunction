# sub x28, x24, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/sub
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 1688
return 1
