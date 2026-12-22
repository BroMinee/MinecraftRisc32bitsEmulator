# addi x19, x19, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 3264
return 1
