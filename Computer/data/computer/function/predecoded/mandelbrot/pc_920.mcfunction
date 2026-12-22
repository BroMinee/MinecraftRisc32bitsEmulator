# addi x23, x0, 128
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 128
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 924
return 1
