# xori x11, x27, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value -1
function computer:instruction/xori
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 1364
return 1
