# xori x9, x9, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 1
function computer:instruction/xori
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 4844
return 1
