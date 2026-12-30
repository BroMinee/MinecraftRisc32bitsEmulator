# mulhsu x9, x7, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mulhsu
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 36
return 1
