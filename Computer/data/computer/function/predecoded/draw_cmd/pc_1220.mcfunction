# addi x31, x31, -18
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value -18
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1224
return 1
