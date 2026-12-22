# addi x1, x1, -1999
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1999
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 224
return 1
