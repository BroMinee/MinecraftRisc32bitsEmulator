# mulhu x6, x13, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/mulhu
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 11856
return 1
