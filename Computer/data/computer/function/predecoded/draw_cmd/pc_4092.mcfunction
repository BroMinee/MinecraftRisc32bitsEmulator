# sub x18, x18, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 4096
return 1
