# xori x14, x15, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1
function computer:instruction/xori
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 3216
return 1
