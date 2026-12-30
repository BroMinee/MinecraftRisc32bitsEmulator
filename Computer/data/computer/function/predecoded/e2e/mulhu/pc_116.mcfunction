# mulhu x27, x25, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/mulhu
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 120
return 1
