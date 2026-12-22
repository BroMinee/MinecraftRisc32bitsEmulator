# addi x30, x30, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 8232
return 1
