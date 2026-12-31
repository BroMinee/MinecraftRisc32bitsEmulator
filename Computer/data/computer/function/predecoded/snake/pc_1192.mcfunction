# mulhu x14, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mulhu
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1196
return 1
