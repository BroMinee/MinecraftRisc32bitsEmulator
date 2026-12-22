# addi x5, x5, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 2012
return 1
