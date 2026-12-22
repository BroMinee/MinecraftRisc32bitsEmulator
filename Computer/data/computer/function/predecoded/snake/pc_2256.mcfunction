# xori x5, x5, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 2260
return 1
