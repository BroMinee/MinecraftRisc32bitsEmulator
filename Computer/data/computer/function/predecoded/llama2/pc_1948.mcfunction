# add x24, x24, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/add
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 1952
return 1
