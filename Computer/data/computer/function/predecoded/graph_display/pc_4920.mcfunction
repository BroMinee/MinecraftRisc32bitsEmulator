# addi x14, x0, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 44
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 4924
return 1
