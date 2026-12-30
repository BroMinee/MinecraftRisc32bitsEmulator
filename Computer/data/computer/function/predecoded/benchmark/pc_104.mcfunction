# mulhsu x25, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulhsu
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 108
return 1
