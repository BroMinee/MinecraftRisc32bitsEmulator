# addi x20, x0, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 3660
return 1
