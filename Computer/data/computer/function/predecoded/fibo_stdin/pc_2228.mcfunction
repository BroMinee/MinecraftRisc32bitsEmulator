# sub x30, x0, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/sub
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2232
return 1
