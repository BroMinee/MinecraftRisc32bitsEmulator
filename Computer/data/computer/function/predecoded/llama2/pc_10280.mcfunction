# mulhu x12, x14, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/mulhu
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 10284
return 1
