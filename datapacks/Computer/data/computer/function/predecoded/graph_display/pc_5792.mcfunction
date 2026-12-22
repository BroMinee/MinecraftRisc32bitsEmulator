# addi x17, x17, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 5796
return 1
