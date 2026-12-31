# sub x12, x30, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1528
return 1
