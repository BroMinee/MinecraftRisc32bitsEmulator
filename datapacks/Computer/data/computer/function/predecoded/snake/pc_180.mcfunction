# ori x14, x14, 80
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 80
function computer:instruction/ori
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 184
return 1
