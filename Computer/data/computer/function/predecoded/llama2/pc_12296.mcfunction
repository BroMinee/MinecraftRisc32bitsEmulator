# mulhu x7, x14, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mulhu
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 12300
return 1
