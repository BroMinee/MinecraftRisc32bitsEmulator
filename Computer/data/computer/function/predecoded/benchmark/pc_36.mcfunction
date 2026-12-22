# ori x31, x7, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 15
function computer:instruction/ori
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 40
return 1
