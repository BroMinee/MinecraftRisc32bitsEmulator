# xori x30, x7, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 255
function computer:instruction/xori
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 36
return 1
