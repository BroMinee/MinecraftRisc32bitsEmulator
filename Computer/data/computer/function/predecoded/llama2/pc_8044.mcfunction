# xor x10, x15, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/xor
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 8048
return 1
